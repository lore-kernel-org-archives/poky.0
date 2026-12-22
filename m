Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.63216.1797899175466865616
 for <poky@lists.yoctoproject.org>;
 Mon, 21 Dec 2026 16:26:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=ozczr7LW;
 spf=pass (domain: smile.fr, ip: 209.85.128.51, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so2598705e9.1
        for <poky@lists.yoctoproject.org>; Mon, 21 Dec 2026 16:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797899174; x=1798503974; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Gvz4GjIrRLqm15rw8DZY0KQUNJFn/hCddU9pk/ihSxM=;
        b=ozczr7LWGmjFWojHmuIIlfxD/NgIrz0sk4kELTdMwE9blaRgycBhbjXejwH0AyP/gQ
         ku22jEIgvCaIbjNhnZzN7F4vkXYzVfQHqsR/rS38SeFxhApLLwPKAUtUp6LWWlqtLFYw
         wQtojEFbyhUTYWiCE1OX0qSW0yopte9uAn3AbAWDTuBaLhCYpZOQYv4h53epaWOAQg6M
         ZxF8PV3HqyS4o99vGDktkHyzQ76eQz2U46Shupmhr3G6cFaUYBsDp9zMKPvCgxoZsrA5
         xoFBlROzwuCuLOrklbBTNCe4NXXTyJoKlvBUo2YnQSzQ7PO7TuIWCOB6JPWGxXsyFfEh
         Mb0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797899174; x=1798503974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Gvz4GjIrRLqm15rw8DZY0KQUNJFn/hCddU9pk/ihSxM=;
        b=sYhKfPr3KzUyNZBMOFt0aYY2Lct0Ffr6qLRDtSKZSzV5QkxWd8c/64Obe0SnyZN8VH
         QpPEx4Es6BVIeRsJ/jAu772lCr3FiWUCRYiUTZ2zjdZdkCSYLLAiOe9J4a32rmxStMCU
         sGM/JvyW/ZB0kabIKDaLkisg+BYwRqv7BXY3oe+w2y9X3GffdAhABuUfzNEEy8GSwfzl
         L68OfKV/9yfEtypX4LHMMxzU9OeB15TbqFKU3l1AJ+xWVkPSXIL+kgrF4SQ1UQCKCFLW
         ZNbirAjzymZhARdfZ1yfBJzMRApJ+cPH/0w/XYz4YK7rVRKf3OhWQH5bZu+gE8jE4bca
         z55w==
X-Gm-Message-State: AB4q+uHbA8uOTytK0IuSkKctwu3xisX/ev2EaMv5pUUBMyLeh+apNRsU
	FFyYabPHdi74yIjQ0ITsRYM/UbkKMN+bVyIgsNZpCZn/Y9mf7iYOWKLd1xoFUCnw985Ni2hCU8F
	2s2Nq/C4=
X-Gm-Gg: AZFdTZdL39IeJp7EnWTstp2Q6OtRp7CVGU4DLtyErjXgwMW13YVpNTnAMlKrzRB1VLi
	zR7vtU7dTBDqlwPlPtrkD9k/INu2d7lvur+b5bEOCLwh1DK0d4fcA5RYSNZCzbcHbqCClCoHa0L
	Z+qFQFIhXNdaIN44Zq0mjo+zx9SCOydyrX0jQFLRXEZKlmqtx/w0K+pyuEp9hYtu9iogGZcUoDj
	7jSbbpUhsLfqPp59kBwyczw/T+7xjyg2lrpEbGgz/f8Y84AipfSycgq1GcLeEWW7aBdL5XAmz4a
	LAli2BBGQS4ir/kBNSCFFaOwEZiGlZtPbGMbZS3R/+LL2G/bAP5wVcAhh32AstfGRhfb9BD1vE/
	40cSp7FseC9uIrjCdbK9U0EUpkQ9jdluyBkqJsYrv+NoPfYvNcgCp+xS5/iIng+t9xxKP1uTT37
	/QwaY0KhfAwy+3b1OG90p8pghg+BBTyIUK5HHJCsg1JLnydqYAgHMDlu+UDmPbwtxX4imoDlpKh
	smz4caiPiz5w4lIs+D6Fsa+k9eo018LEQy4PfU2gFDbK8UjV6mZ7OJwKv8LgIqIdLtWAe60iYET
	CSHj7TBvNPuAEKACOEMwvqHVyaoJ8DZzBdWcpnk7adNGugtWJCqGqtXaM3TCnr5ixelpE9pPBfg
	zgOLic9hlEMaAGHdAhjH54DdIDNE/25ISw0UKLwW4xa8MxOfboaTXIYi+a2Lbo8Stvtv/dI4=
X-Received: by 2002:a05:600d:82e6:b0:4bd:c422:c8aa with SMTP id 5b1f17b1804b1-4bdcf8bea79mr5815355e9.31.1797899173870;
        Mon, 21 Dec 2026 16:26:13 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc8598d1fsm45911465e9.4.2026.12.21.16.26.13
        for <poky@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:26:13 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: poky@lists.yoctoproject.org
Subject: [meta-yocto][blacksail 4/4] yocto-bsps: update to v7.2.15
Date: Tue, 22 Dec 2026 01:26:08 +0100
Message-ID: <33da5ad512246f18809efcfbefb33fbc4b6e577e.1797899075.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797899075.git.yoann.congal@smile.fr>
References: <cover.1797899075.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <poky.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <poky@lists.yoctoproject.org>; Tue, 22 Dec 2026 00:26:18 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/poky/message/14011
Content-Type: text/plain; charset="utf-8"

From: Bruce Ashfield <bruce.ashfield@gmail.com>

Updating linux-yocto/7.2 to the latest korg -stable release that comprises
the following commits:

    497791a0a96b8 Linux 7.2.15
    53173c77df208 Bluetooth: forget a peer's RPA once it advertises its identity address
    d7d6ff98d5d1b net: skbuff: propagate shared-frag marker in skb_zerocopy()
    9dea2e237ffe2 fork: don't create io threads once PF_POSTCOREDUMP is set
    915fa76e22589 fork: move the coredump and exec checks into create_io_thread()
    be2156e8d61c7 exec: cancel io_uring requests before de_thread()
    00edc2319f19e kbuild: link-vmlinux.sh: improve detection of third pass requirement
    4c9c0235f8e45 platform: cznic: turris-omnia-mcu: Add missing MODULE_DEVICE_TABLE()
    8df7b995ebef4 iio: hid-sensor: als: scale each channel individually
    99d13ac9f46d7 smb: smbdirect: don't hand out already failed sockets in smbdirect_socket_accept()
    c13279523ed5d smb: smbdirect: release failed pending sockets of a listener
    e08d8c2a02275 smb: smbdirect: don't wait for RDMA_CM_EVENT_DISCONNECTED in smbdirect_socket_destroy_sync()
    aaf8a64a3fbf7 ksmbd: wait for negotiation before receiving another PDU
    e09610b541f27 Linux 7.2.14
    3d15ac36ce174 pid_namespace: prevent TIF_NOTIFY_SIGNAL from interrupting the reaper
    de4ce7a7e3ba2 coredump: prevent TIF_NOTIFY_SIGNAL from interrupting coredumps
    649c6e593ad62 signal: allow taks to temporarily block TIF_NOTIFY_SIGNAL
    0182428fb2ae8 exit: hang up the tty before closing the files
    14c7de6ca2393 fork: release the files of a failed fork after sched_cancel_fork()
    faa706f087f9a ptrace: refuse to change the signal mask of a user worker
    9599034284441 signal: only SIGKILL and the freezers interrupt a coredumping task
    7a6afc7fa9750 signal: don't retarget shared signals in a dying thread group
    a0f09ff4c6b93 coredump: hold RCU while releasing parked threads
    7271c064dd60d ftrace: Initialize modname and offset in print_rec()
    33a078f04e264 asymmetric_keys: reject trust keys without IDs
    63b19ec2863b2 keys/trusted_keys: return immediately after TPM unseal failure
    be761640fbf42 KEYS: trusted: Fix blob allocation size in tpm2_key_decode()
    6fc0c818b1cac KEYS: Fix key_reject_and_link() race with keyring restriction
    cf1af7df80e38 keys: Protect the read method check against type removal
    84f7c699f8d13 keys: make keyring indexes independent of kernel addresses
    dea367df18e3a keys: Protect the type name while describing a key
    b4dfda438fee3 keys: Check the authorization payload in process keyring searches
    5c6a9512887a6 keys: Avoid the owner account dereference in named keyring lookup
    72debb893a4bb io_uring: keep the drain active when a deferred drain request is started
    7be9e9d997e0d io_uring: end the drain when the drain request completes
    857aa2012b91c io_uring/waitid: prevent cancel reference wrap
    4bfec43cf844c io_uring/wait: wake real-time waiters from hard interrupt context
    6cc019eadf128 io_uring/net: keep recv buffer select length within MAX_RW_COUNT
    d379a8db88e5c io_uring/poll: don't loop on HUP with multiple references
    df705a274da10 io_uring/timeout: don't lose a cancel as io-wq arms a timeout
    9d5ba7e121dc8 io_uring/timeout: don't flush with the sequence behind the last flush
    db2cdb40d9f8f io_uring/timeout: don't put a sequence target behind the last flush
    eb2a50d8235e4 io_uring/poll: avoid retry wakeup loss when dropping ownership
    a01f35f52314a io_uring: look up the file before queueing to io-wq
    d402e2da23b89 io_uring/timeout: don't end a linked timeout with 1
    17a03003bdd76 io_uring/timeout: no ABS update of multishot timeouts
    97b8dc36ba3cb io_uring/net: don't retry recv on uncommitted buffers
    ee0bf68a63fe3 io_uring: don't pass restart error codes to userspace
    7299a32764ab8 io_uring/openclose: keep the lock in io_pipe_fixed()
    e3e19f7019847 io_uring/sqpoll: let the thread sleep on disabled rings
    21feda9465760 io_uring/kbuf: handle index wrap in last buffer check
    51f4ee29bf056 io_uring/zcrx: fix buffer offsets in areas above 4GB
    b779d47fdae80 io_uring/napi: don't busy poll past an expired timeout
    981621d6eadcd io_uring/napi: make stale entries time out after 60s
    c1c41f740888c io_uring/wait: no early -ETIME if min_wait finds work
    b0e0256dd45a5 io_uring/timeout: use the right clock for ABS updates
    ba1d5cf3c948c io_uring/timeout: keep repeat count on multishot update
    4f229e93dffe6 io_uring/timeout: don't skip over reached sequences
    40ce56dcf1a78 io_uring/fdinfo: fix CQE dump of CQE32 rings
    a3bc9b2e7b3c0 io_uring/register: keep 128b SQEs intact on resize
    4b7aaf3ce9d53 io_uring/register: handle index wrap when resizing
    37d8caedace34 io_uring/register: don't wrap 32b CQEs when resizing
    a08a28e125b34 io_uring: don't split 128b SQEs at the SQPOLL cap
    89f3d0dfef794 io_uring: drop the CQE cache if a refill fails
    27cee9c0f7789 io_uring/futex: allocate private hash before waiting
    34eef9b254f8c io_uring/poll: drop stale double poll entry on rearm
    4ce1acd224483 io_uring/wait: look at all CQ waiters on wake up
    92bfadcbe0a9a io_uring: wake ring pollers for local task_work
    11ca374f18cd4 io_uring/cancel: let CANCEL_ALL find parked requests
    8ed3d8d7d9ec6 io_uring/cancel: recognize "no timeout" on 32-bit
    a93aa29cbcbed io_uring/cancel: don't forget that the work was running
    6773939d93fa6 io_uring: don't lose a cancel as io-wq parks a request
    f1a2919e0d834 io_uring/poll: don't lose a cancel as io-wq arms poll
    300665d107478 io_uring/io-wq: let cancel find picked up hashed work
    50eb342b1c452 io_uring/io-wq: don't exit with a creation pending
    18bf64cb927aa io_uring/io-wq: don't strand work when a worker exits
    d0494e51aa02b io_uring/io-wq: don't go to sleep on pending work
    8c94677e2b614 io_uring/mpscq: disable preemption while pushing
    aaa06bb9fc033 io_uring/cancel: rearm local work wake up before sleep
    d29be0d1a6724 io_uring: don't lose the DEFER_TASKRUN wake up
    abdc57c7ebaba io_uring: don't flood a cancelling task with task_work
    92e20e9c72bdf io_uring/io-wq: don't hide a link from cancellations
    fdb771015c1e1 io_uring/io-wq: don't lose the signal that ends work
    c347691e5dc54 io_uring/wait: don't spin on a stuck overflow list
    685b494832003 io_uring/cmd: don't leave list poison in ->hash_node
    c10ad2813e151 io_uring/waitid: own the request before clearing ->head
    75395db7a9b40 io-wq: order the exit bit against worker creation task work
    e33e2718c62a6 tracing/syscalls: Use copy_from_user for the faultable syscall buffer
    5597bb8db6855 tracing/histograms: Verify event_call identity when updating synth_event refcount
    3ec17e0b23a84 tracing: Fix 64-bit and signed histogram fields on 32-bit kernels
    5afb9317e2eeb tracing: Unregister field variable histograms when the command fails
    9631dbccd3c64 tracing: Save the event file instead of the compatible histogram
    64993d970dde2 tracing: Reject incomplete event filter expressions
    d6d991afe775a tracing: Hold trace_types_lock when resetting last boot data from readers
    dab2bd4d67ad5 tracing: Hold trace_types_lock when updating modules in persistent instances
    00d90a21662fe tools/dma: fix building with O=
    73820561d8cbf Bluetooth: L2CAP: refuse __l2cap_chan_add if chan already has conn
    4e7f5dd22b5d9 sched/fair: Avoid overflow in place_entity()
    cc190c4073f57 mm/damon/core: error damos_commit_quota_goal() for zero target_value
    57c0d5281666d ntfs: take invalidate_lock in ntfs_filemap_page_mkwrite()
    7dd1c2fec6ebd ntfs: fix race between fallocate and mmap reads
    cc2839946328c sched_ext: Wait for SCX_OPSS_DISPATCHING before moving tasks off DSQs

Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 6ee74fbbe3a36dabb7f8f85ee10691eaf8aa3252)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta-yocto-bsp/recipes-kernel/linux/linux-yocto_7.2.bbappend | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-yocto-bsp/recipes-kernel/linux/linux-yocto_7.2.bbappend b/meta-yocto-bsp/recipes-kernel/linux/linux-yocto_7.2.bbappend
index 4584b4b7..0391fc7a 100644
--- a/meta-yocto-bsp/recipes-kernel/linux/linux-yocto_7.2.bbappend
+++ b/meta-yocto-bsp/recipes-kernel/linux/linux-yocto_7.2.bbappend
@@ -8,4 +8,4 @@ KMACHINE:genericx86 ?= "common-pc"
 KMACHINE:genericx86-64 ?= "common-pc-64"
 
 KBRANCH:genericarm64 ?= "v7.2/standard/genericarm64"
-SRCREV_machine:genericarm64 ?= "278328a7e4f0b7d4ccaea67b55951e8b7551d166"
+SRCREV_machine:genericarm64 ?= "3eb27e40c7e336d43b8ca72188ed1d71bec1cd0e"
