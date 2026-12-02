Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.36700.1796221296053277562
 for <poky@lists.yoctoproject.org>;
 Wed, 02 Dec 2026 06:21:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=e9N3cURz;
 spf=pass (domain: smile.fr, ip: 209.85.128.41, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so135520405e9.3
        for <poky@lists.yoctoproject.org>; Wed, 02 Dec 2026 06:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796221294; x=1796826094; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0R13WIYG/THjTo0TB8mW1uh6hb4aRFhMyUJG/7UrA8s=;
        b=e9N3cURzy6SvQIwNMdwnj6yUnanAyCTQj3kyb4UKHDsrSzt0aKNq9N10IvUvchPTgj
         iPH2X9+fNWOO2qWwH2sHbf8A0VtkQX+PYwjznz75nPfEVrt0dOlS8ojCTMzZdxXShser
         Xc1We4B9NmBFuUeo7i8UhoPM7bL4mQhS2R7/0jAV1WkitLaIkWNRFIUGIEKSePmAvCek
         K6D9QLnxTg4n1vEdwGblvcewLZmZ9KnyI0vZb6wtZRaQi692iqz+ZT9rBeGxqM1gVtyr
         P/16kKiBAK33PTRz8BHUD2GTbIdDXaq7WmEe/D0iY3txiJIBe2XfShXdvGUcEiqBLkuy
         hOFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221294; x=1796826094;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0R13WIYG/THjTo0TB8mW1uh6hb4aRFhMyUJG/7UrA8s=;
        b=DDOhm18JBpamFmlh6s0RnnLvynStUAQicbSAtTUG9byUVgzauN+b9U0R27L3Y2lQP5
         fc3W/06EmYmUv7+orT69ZkMouClRnB7DHfg3N3bQUw8rOR/kAPnFUsW0UmHIizuE9/WU
         PtyDAuzisQ7M5UvL/BCYo9YGmMOMlQtpwbOQpA5S+0YWLa4iRaaGVWLJlvy+RelrVwNs
         CG56L1LP9NPBd+qRIAxuzAO5z+zTjSjJlg8F7XZVeYoFkwwn83nhoD9l48D4L3gEOCLn
         05wwnKcwWp5ULBhVTCrpLqwON+ppQkVUfqNheGlEaErUX4voOCKMgMH80onnDHa83Jsj
         derg==
X-Gm-Message-State: APuU4Z8Lb4O3Nj1R0PDHves5nzREpCqHQ4fMdEbmKmjc9Am1GL1vmmsA
	gMiu55qRwHDt1CnfQPtuPozTPd4fTtY1/AzyQU38I/RW/4d6lNt0F2WLMxXbUXG6H+02jaRBeyF
	+Ai+rtBM=
X-Gm-Gg: AZFdTZfWBLCpc2ZjW4jrfXUl1MUnAbV3Bo2gyu23nLO7sMmNHqzceV66UajMAbXJAva
	djzvNKKlPl576PcnAA9MlNSHGfR7LZWVeGSG5B8TjqpaTdUEOeTnR+AObUBDVlx9utjb6ASpOfV
	8hTwjCwQZzZVMpJ/MYvcHwPDLR8BkFxrZXDyd3UE6ZtN+KiEJxftClSshz8eTTlzsNW8nLoiJ3D
	oJSInRyWzbm78vHQt6x0bcLec0FBN/xewitJrN7nNdbM9XuDBVIWqDIv5n7gwxSvT7kDNgLQyno
	/ZdvJBmGUc4IlJQdh8T9zx6qNECM2JcXutmUw0AOkGRJyPeQs2rgXz91HvRTOnWMFXzlAnp5HGZ
	Iz14kiJDfC418X5TOahy+igjItASReFX0L4mjlLAgQaD3zhOIQZrN+DZo8DXoaha/J8Tttot1OI
	DarRdkpKCjLKnwAgWz9mRqp7l7ynmuqg5gK3uCiJrXRqzlvgCVbw35fUplADVKOI1Q9mPHQdakX
	4lS3DLl1V3XRy+UTgqlhYZmMb5i5QhYsbl87KqS+0cH7hjU2yFGXGZQoxg7UUykfln6PHgVe9/H
	5cbTrN7NZTbSUVgBv8I5zy4kJa5Zs/qFaVZMjj65r5P6qW8FzB38UEhhsILoyOYnUmpE+Hf6iXF
	zC1Gxh48mLLVQ8eo8VfLJXXjWWNqddg==
X-Received: by 2002:a05:600c:a085:b0:4a2:526b:d410 with SMTP id 5b1f17b1804b1-4bb8881092bmr810948585e9.13.1796221294580;
        Wed, 02 Dec 2026 06:21:34 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00f9b2b638fc091846.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:f9b2:b638:fc09:1846])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865b1sm1126914635e9.5.2026.12.02.06.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:21:34 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: poky@lists.yoctoproject.org
Cc: Paul Barker <paul@pbarker.dev>
Subject: [meta-yocto][scarthgap 0/1] Pull request (cover letter only)
Date: Wed,  2 Dec 2026 15:21:23 +0100
Message-ID: <cover.1796221172.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <poky.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <poky@lists.yoctoproject.org>; Wed, 02 Dec 2026 14:21:39 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/poky/message/14008
Content-Type: text/plain; charset="utf-8"

This series is the last one before releasing 5.0.22.

Those are the patches from the last patch review:
https://lore.kernel.org/all/cover.1795804516.git.yoann.congal@smile.fr/
(No change, no review)

Passed a-full on autobuilder:
https://autobuilder.yoctoproject.org/valkyrie/?#/builders/29/builds/5200
* buildtools/5105 failed on what is most likely a NFS glitch.
  retried in https://autobuilder.yoctoproject.org/valkyrie/?#/builders/43/builds/5108
* oe-selftest-fedora/5159 failed with what looks like an old closed
  AB-INT bug: https://bugzilla.yoctoproject.org/show_bug.cgi?id=13827
  Retried in https://autobuilder.yoctoproject.org/valkyrie/?#/builders/48/builds/5162
* qemuarm64-ptest/4991 failed with 16267 – [scarthgap] AB-INT PTEST: python3 failure (test_wrong_cert_tls13)
  retried in https://autobuilder.yoctoproject.org/valkyrie/?#/builders/61/builds/4994
I don't think any of those are related to this series.

The following changes since commit 34e15a437a792db6778fe1bf62617b307c7f9945:

  yocto-bsps: update to v6.6.160 (2026-10-29 10:01:25 +0100)

are available in the Git repository at:

  https://git.yoctoproject.org/meta-yocto-contrib stable/scarthgap-next
  https://git.yoctoproject.org/meta-yocto-contrib/log/?h=stable/scarthgap-next

for you to fetch changes up to a3c4919934585082d03e1da5924ab075b6ccf03a:

  yocto-bsps: update to v6.6.162 (2026-11-24 10:58:02 +0100)

----------------------------------------------------------------

Bruce Ashfield (1):
  yocto-bsps: update to v6.6.162

 .../recipes-kernel/linux/linux-yocto_6.6.bbappend    | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

