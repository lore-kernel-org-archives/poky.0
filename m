Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.62651.1797899172346474447
 for <poky@lists.yoctoproject.org>;
 Mon, 21 Dec 2026 16:26:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=F/nXzpGh;
 spf=pass (domain: smile.fr, ip: 209.85.128.50, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so2332095e9.3
        for <poky@lists.yoctoproject.org>; Mon, 21 Dec 2026 16:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797899171; x=1798503971; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d5D6fEmxLwspsMS88Sc7l24F3nrI4WdecpaimCutZQE=;
        b=F/nXzpGhR72VKwI/D/wTrJYx3fuDjUGyFriZQ+kUpBmA4Szwt7WtlDLJPe1MSFKNlx
         MH/oag+fLYRfZmjkifclaSsuF07FwRHJ8NjRbwFLX8JOVKASQybtlBF01KmRosexcVV2
         L2hhoFNRVE5DOKHcd31OuSXG8jidib72S8LWu5yhN4j0TJ0YSzNxWvCVlEnJTQVoDQLM
         wYlmbxQsjYN+KJy3tfMxmtmK2TRSUDor9MOKODyFKL7ztaF8IgVvDwa+NeZmsgUF44Sx
         dmqZ0DYgo/1yQso2LAmgEC/SJyCovMD71/kgPzGPxEViEwwKhADJ1573TK73bsD9+0+Z
         0QhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797899171; x=1798503971;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d5D6fEmxLwspsMS88Sc7l24F3nrI4WdecpaimCutZQE=;
        b=X5bq0/oVbaLvSIiTo8E/h6/41oI2/rJNPxzZ+yz5cgMBUfI3axjNbhAtEXMVYaUhHm
         OLN3Qd0a82rssv7DJFl8NI9pMDqF33OJFxnrqYcx4iQ1KpSA/V/NNg+0BCBJh/2EFT0Q
         OU7RQQDfssBzd7KssdkJfxjT3G/fVxEVpQlMBYa0EOGmueRp7paGBD7ojkIPBrti3Dh1
         VUrCLYjuzqtQUFcjPAj7EDe6DnbVcfeOHVqXiFmh0U4llP5iv4YJCE6k91PIo5Zpybrq
         yDLP3DWFf2LPwqxzFaQ1L2WcPs1l5Rvv8QT26wk8ezrlJ+M7DA5Kc6BRgHFyBEymofdt
         4Atg==
X-Gm-Message-State: AB4q+uF8oT8bBYJEbrlUxcoDQown7accyMQiMx+gXuxCa8gDgJmydP9E
	/zoXzSnUvxKsewl04YLo/l23WNxM8oYYw2kZMruh2zpgk1euoHzc591EY14gQQ26cepqmn+YYg4
	UXb2gXcY=
X-Gm-Gg: AZFdTZdi6Lc4cELfKneGkLdd5aAM+FOzo9Ffx7Nf4ZLsCO1Xb/b/onw+pH6fHSq17Wu
	B1c8MXC2mpK70TwmdpLZ/L3Y/ZLgklHvvXnLg05OJ5AAABIcVDquDH34Tpr17pWkaQgR93VHe/y
	778PN7jRPE5bXkZ5qIHOA9/XE9HPDUy/SGl25Viy+FSyT+Ppww7uiQl/k+5F9StVdNgrv1whoTk
	ue+aycvBW0lQI6DHx3bHNB9S5CWqAy1KuH/DCjtUjMHkRzqvEDubQe7umKZ6DLHi0NQ7RwXV/sA
	fWRRx7epvzAPU1oYkpB/Ub4iFaeAcvToIco9R7trd1Ydf0Ldpwts0FWmXUoKXBpVUVdRPo3uixh
	jMH73gqpBGnVDR4TYzA4dbXR2rT3FjeDJWwv+KjFbCr9KTxbRXR+ljtYL7wIELuHo8dJB1Pqbq2
	zN2ed4yBLEOa7TM6xYKUdHL6XiC/zYPg8p/0tZCrEzqhKVbjL25jcpNHq5Bdjyjccdm+fQiwifF
	hzjhM9RRalxZqBbU515wJU6+EazqIOK39OJN/da03lnCMPducI7FJSS/pUlpIB+8UfiGEslyhJh
	dIf0Vz8S3wqfNPe5c199YbCowfBtFCyzPH3bpRtaGI9mQ61AGEo3HQykzBb2hv4pxkKEEy42nP+
	5eR/bP/hJ6N6iiKVZzvsqLxmd/sANIv9TaZZEij2slk7hi6WQBR3kxiDKzL9YKUcfZm14jEA=
X-Received: by 2002:a05:600c:4e86:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bdcf8aa528mr6859595e9.17.1797899170573;
        Mon, 21 Dec 2026 16:26:10 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc8598d1fsm45911465e9.4.2026.12.21.16.26.10
        for <poky@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:26:10 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: poky@lists.yoctoproject.org
Subject: [meta-yocto][blacksail 0/4] Patch review
Date: Tue, 22 Dec 2026 01:26:04 +0100
Message-ID: <cover.1797899075.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <poky.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <poky@lists.yoctoproject.org>; Tue, 22 Dec 2026 00:26:18 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/poky/message/14009
Content-Type: text/plain; charset="utf-8"

Please review this set of changes for blacksail and have comments back by
end of day Tuesday, December 22.
Note: this is a day shorter than usual: We plan to do the 6.1.2 release
build on 23rd, CET morning.

Passed a-full on autobuilder:
https://autobuilder.yoctoproject.org/valkyrie/?#/builders/29/builds/5365

The following changes since commit c5b4882e75c926e44e141efcdb7e3f75945389ab:

  poky.conf: Bump version for 6.1.1 release (2026-11-14 20:25:56 +0000)

are available in the Git repository at:

  https://git.yoctoproject.org/meta-yocto-contrib stable/blacksail-review
  https://git.yoctoproject.org/meta-yocto-contrib/log/?h=stable/blacksail-review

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

