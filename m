Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5842.1798010494585397800
 for <poky@lists.yoctoproject.org>;
 Tue, 22 Dec 2026 23:21:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=aztQbmy1;
 spf=pass (domain: smile.fr, ip: 209.85.128.47, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so15232155e9.2
        for <poky@lists.yoctoproject.org>; Tue, 22 Dec 2026 23:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1798010493; x=1798615293; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eg9KOQ+xrHy0qJnPvIy/wToIgBCgS4A2y4ACu/ddJZM=;
        b=aztQbmy1xysKoQjLzAVE9j4+LklNrlqcQKdbVdWx8P1L+EtKTUEtEWDV9L+9P7IBFs
         VK3cGil49v2qd/LcLZnR6nr937BLm19iFAz8x5AlGyGsJIb/5CRoc5C5MFdbfH1Sb7j9
         094G58wOvgsj71QZkTfdXcxgHipnH3X3XCsa4rNIXkzabxLGgCKzm1PFlrucbxNYil9l
         ycpyDx4yIOQ8Q4h7yqIzsKX27HvSQ6xqn89Tq99u798+zvDiZXW6Jf5BB6V+wrF2yTga
         bYPkQDRhGfTrh7nH8tzeY22Yn88acMzgzedZcrW/pAuf172rOvgrJsXj6/3V52OHRybf
         A4QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798010493; x=1798615293;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eg9KOQ+xrHy0qJnPvIy/wToIgBCgS4A2y4ACu/ddJZM=;
        b=MHcbjfiWmfzQ4PwaN4iWfjzdHhdCmfBYy87DJu4pVa7aL8RU7V1GVKrVLG8tbhlX9i
         adGFU+IBbKBe+stbMaMp2BkgSRlKRvmhWK7Li7vvcQEESTuKsYol1gHjh6pYaUSuV2kR
         AEMpEd9PkTDYTZLZY+0tQFRB852ZOrpzlSONfPjJFFCjbESBH2PYmDLLgmSCq70Mf5nh
         R/JQhc8m5j0RDQfid8HfBX11y4tj0fxykqqo1HUSIqkk+FwOqwn2vJD7qZSFf1gR+3vH
         qTAN3jXQi8zH/JoYHElXs532gUbVcJeb8ByAW/8PMPHHssCslvN7gjdTVcIQXEo6bhr6
         7NpQ==
X-Gm-Message-State: AB4q+uGJC1hAiMtWQbVNx2N96J9/xq2wiJiy/xdFGjSvh2AqzsDYJ2e6
	aIfYZODjzOl1pm3LEkN0MmhVCadrxHI1DVbNPxcVCxGMnfAxUvIFHzh2HZakqNZSduOuItIJXYa
	a4TIah1A=
X-Gm-Gg: AZFdTZeusbenjk0RRy58SwnBN5a5TFgQzarhRiqNC1h5EInYKFYwMmRVb3GbKLS6eN+
	D+qbt7tZLrQnAvuPTGLKASq1LA6n/uW60/iwHCXAYumDtQZqFxkLcDeTrbUJrfLR9xyhdm7mjRL
	QRXJKi2fag2v2LAb6DAXQ6/QHUtQShomnSDDJz1IZdox1qGK8U8RWh9X6acSmla8S6IjMqQgyJv
	QiW7UvsJnpxjg/L3RYhXQkyolIB53Ru5k6F7EFyyGCz85nYHlaH12q484EZedmTJz4322HtmxmZ
	oRGa8idBYDnsXjAFdtyYyi+qZ64llHIKN6afR4Ay0cWBmXUSGKFmjzUdMWfVC31Mfj+vDejo0Sd
	2u7fUeCi2Uur3bjkRsCTtU3rsUmnkVDUCcG7d1N3VNa3NQpwGRICXLUGTkBvOlrlLMSYOcsUvrv
	A8rMVV33oEPTEX23bvEWhqnrx6+gluvCVNe5FA2c7aLiG2HultnNxIZsJPLZsIVWNZe8VfkxZ6P
	uIlp4ry2w2ZysL9Iubowj6sQdohXrgWAjghm2TxcTYowbNOs5R0QLRYZ/qyELQNOH6SZLIYApAF
	QqgpEK56IbFpT8+yAfrIbr5xcfLP8fv/1diBNo1kRXhxfb6kq6cPvBHlglDNad7asw0txo9pUZm
	Hx5SgKdTn0ACjczTLanNN2VK4XFDANp24UgGbaATB6FcUduwYBFQMcw65mO85Hlhuox1LuUE=
X-Received: by 2002:a05:600c:a00e:b0:4bd:ba56:1019 with SMTP id 5b1f17b1804b1-4bdcf8b47a3mr87923165e9.19.1798010493080;
        Tue, 22 Dec 2026 23:21:33 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm299641845e9.2.2026.12.22.23.21.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:21:32 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: poky@lists.yoctoproject.org
Cc: Paul Barker <paul@pbarker.dev>
Subject: [meta-yocto][blacksail 0/4] Pull request (cover letter only)
Date: Wed, 23 Dec 2026 08:21:23 +0100
Message-ID: <cover.1798010302.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <poky.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <poky@lists.yoctoproject.org>; Wed, 23 Dec 2026 07:21:42 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/poky/message/14015
Content-Type: text/plain; charset="utf-8"

Those are the patches from the last patch review:
https://lore.kernel.org/all/cover.1797899075.git.yoann.congal@smile.fr/

Passed a-full on autobuilder:
https://autobuilder.yoctoproject.org/valkyrie/?#/builders/29/builds/5365

The following changes since commit c5b4882e75c926e44e141efcdb7e3f75945389ab:

  poky.conf: Bump version for 6.1.1 release (2026-11-14 20:25:56 +0000)

are available in the Git repository at:

  https://git.yoctoproject.org/meta-yocto-contrib stable/blacksail-next
  https://git.yoctoproject.org/meta-yocto-contrib/log/?h=stable/blacksail-next

for you to fetch changes up to 33da5ad512246f18809efcfbefb33fbc4b6e577e:

  yocto-bsps: update to v7.2.15 (2026-12-21 11:15:22 +0100)

----------------------------------------------------------------

Bruce Ashfield (4):
  yocto-bsps: update to v6.18.63
  yocto-bsps: update to v6.18.65
  yocto-bsps: update to v6.18.67
  yocto-bsps: update to v7.2.15

 meta-yocto-bsp/recipes-kernel/linux/linux-yocto_6.18.bbappend | 2 +-
 meta-yocto-bsp/recipes-kernel/linux/linux-yocto_7.2.bbappend  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

