#include <errno.h>
#include <fcntl.h>
#include <linux/dm-ioctl.h>
#include <stdio.h>
#include <string.h>
#include <sys/ioctl.h>
#include <unistd.h>

static void init_io(struct dm_ioctl *io, const char *name) {
    memset(io, 0, sizeof(*io));
    io->version[0] = 4;
    io->data_size = sizeof(*io);
    io->data_start = sizeof(*io);
    snprintf(io->name, sizeof(io->name), "%s", name);
}

static void report(const char *name, const char *msg, int err) {
    char line[256];
    int n = snprintf(line, sizeof(line), "dmclean: %s: %s%s%s\n", name, msg, err ? ": " : "", err ? strerror(err) : "");
    int fd = open("/dev/kmsg", O_WRONLY | O_CLOEXEC);
    if (fd >= 0) {
        if (write(fd, line, (size_t)n) < 0) fputs(line, stderr);
        close(fd);
    } else {
        fputs(line, stderr);
    }
}

int main(int argc, char **argv) {
    if (argc != 2) return 2;
    const char *name = argv[1];
    struct dm_ioctl io;
    int fd = open("/dev/device-mapper", O_RDWR | O_CLOEXEC);
    if (fd < 0) {
        report(name, "cannot open device-mapper", errno);
        return 1;
    }
    init_io(&io, name);
    if (ioctl(fd, DM_DEV_STATUS, &io)) {
        int err = errno;
        report(name, "no device", err == ENXIO ? 0 : err);
        close(fd);
        return err == ENXIO ? 0 : 1;
    }
    if (io.target_count || io.open_count) {
        report(name, "in use, kept", 0);
        close(fd);
        return 0;
    }
    init_io(&io, name);
    int rc = ioctl(fd, DM_DEV_REMOVE, &io);
    report(name, rc ? "remove failed" : "removed stale device", rc ? errno : 0);
    close(fd);
    return rc ? 1 : 0;
}
