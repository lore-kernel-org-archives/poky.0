Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34892.1796052594793005847
 for <poky@lists.yoctoproject.org>;
 Mon, 30 Nov 2026 07:29:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=djnQk538;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.49, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a357b1c649so6090292f8f.3
        for <poky@lists.yoctoproject.org>; Mon, 30 Nov 2026 07:29:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796052593; x=1796657393; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UuZXLf9P1FTwiQWwpxj28dLyp3SBelnN0jthfIRQ8v8=;
        b=djnQk538dejNsNWcrEZ9hobozRyds9K81pXAawrj1kT6CJ6duwMjGu+1LbMFERnVQV
         yqqA2+kcnQR4vXr9JDKWI294Spf/Nx2zqRpiW0tAhaNhvRHAVwZGR68nBI/LQu5eg8kp
         UlRU8qOS5wIjRhbOeSeYbhX672BWJn51RRPxI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052593; x=1796657393;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UuZXLf9P1FTwiQWwpxj28dLyp3SBelnN0jthfIRQ8v8=;
        b=M+nqHlPK5Hp3lG0iWU3Rm+m/H0WI7gYrZAr7HrBAx0yVmGMh2fsKsKOQTgC0lXTc6p
         kJoGoNfYKb0yhPASIbMAsHEEBDA34PXmO6JocOiXOkimKU98jKJ5H3pE0v/mwtVu/nhl
         HnxavuzhKwjjTZwAJxiTFuK7EabmiLzfTq6kXNTtXX0iisbhfrXyYx3gNhhd3n0Pw9vM
         2PBl0BKxWsWkCGFs/3Dl7Wo9Va4bgm7qSmtoZ8aTZcfDtbsan1CQMSsRdWjTShfhRUhQ
         hsiLXIZNFx86xN9INB069FePd81ONkT0/wbzdFsgtigeqy69cfuJvfRCHJfRqueDuLtK
         UIHQ==
X-Gm-Message-State: APuU4Z9oZWvCB8uwXZ+7O2roZOse05YnKS1z2Mi0jqK9E82mJyBGlzm6
	AFXmfEJ5XgtlDsAqwCstG1d5O88gnA3OyBy4a8RELuJas9JFhPmkvqYKAkQNXILtHFrXIicIe2x
	6nHBBlgE=
X-Gm-Gg: AZFdTZeOPcEfPZHMbyvXyqnuHLTH711KyzD3y67Rc1MYmMRTudTqngut7C6IR0r3urG
	EMa5qXgFWrG2u2nSpniy+Xnujzjs2Yl323uozgEUR+8A3dE+QnpqKsDfvEV1g3boUluFTEIWhHM
	tEBpgHhGpLxUxSwXBjEZ54khlj+vWy3a2lOoVAqi7zwTuTam/HFlfnqGni2WRriq4xb+SbMyy/w
	0w2jHZK0nu0mcCVlZUVYk8bVG8uPYHrWRXsov/Tglud5r40k3Xl8XiTpt7wK0IQ0bHBE03vpyOO
	gifXZpEKeSLPWvqQ1mgfakgbN/7woZnEBtbXXyOWECmP+Sw0S6ne/r+6mvtwNCPjgKoPMOz1eUz
	rJ3H1m5Gg6Kz79zX4gH8y4ehvI5vSviT5pZQ3uTngyFMUqWlbcgD1AlqmN+rfzQcJXY31qrvZlA
	Vel6JgPQ3SOPS7RbDHoqc/1nUXv4ccfbdM1O2fPHLYPAJgTgWqZw625gkLAYqx28Jjdn2l57uQs
	oqNm+z8XlHYQH37S23SuWsEuM+MTXyMBWaKVw2V5JFpYr/eoVeYMqS89DMZJkhe6K+ag/KSneD+
	zad8SCl8n/o6sdoOf1g4Sot3+AjbfDIKbL99awYUIpMgQbtbjcKeHfGjXQ==
X-Received: by 2002:a5d:5887:0:b0:4ac:84c:70df with SMTP id ffacd0b85a97d-4ac085bb48dmr63254429f8f.45.1796052592557;
        Mon, 30 Nov 2026 07:29:52 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:2444:81bb:2aff:8d84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b9add26sm65765051f8f.44.2026.11.30.07.29.51
        for <poky@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:29:51 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: poky@lists.yoctoproject.org
Subject: [PATCH] layer.conf: Migrate to new layer format
Date: Mon, 30 Nov 2026 15:29:50 +0000
Message-ID: <20261130152950.3473313-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <poky.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <poky@lists.yoctoproject.org>; Mon, 30 Nov 2026 15:30:03 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/poky/message/14007
Content-Type: text/plain; charset="utf-8"

Update meta-poky and meta-yocto-bsp to the new layer format.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta-poky/conf/layer.conf      | 22 ++++------------------
 meta-yocto-bsp/conf/layer.conf | 15 +++------------
 2 files changed, 7 insertions(+), 30 deletions(-)

diff --git a/meta-poky/conf/layer.conf b/meta-poky/conf/layer.conf
index a92e635f64c..ecaa4e29348 100644
--- a/meta-poky/conf/layer.conf
+++ b/meta-poky/conf/layer.conf
@@ -1,18 +1,4 @@
-# We have a conf and classes directory, add to BBPATH
-BBPATH =. "${LAYERDIR}:"
-
-# We have recipes-* directories, add to BBFILES
-BBFILES += "${LAYERDIR}/recipes-*/*/*.bb \
-            ${LAYERDIR}/recipes-*/*/*.bbappend"
-
-BBFILE_COLLECTIONS += "yocto"
-BBFILE_PATTERN_yocto = "^${LAYERDIR}/"
-BBFILE_PRIORITY_yocto = "5"
-
-LAYERSERIES_COMPAT_yocto = "blacksail"
-
-# This should only be incremented on significant changes that will
-# cause compatibility issues with other layers
-LAYERVERSION_yocto = "3"
-
-LAYERDEPENDS_yocto = "core"
+LAYERNAME = "meta-yocto-poky"
+LAYERVERSION = "3"
+LAYERSERIES_COMPAT = "garburn"
+LAYERDEPENDS = "oe-core"
diff --git a/meta-yocto-bsp/conf/layer.conf b/meta-yocto-bsp/conf/layer.conf
index cbb8c82b033..44316ae0e1c 100644
--- a/meta-yocto-bsp/conf/layer.conf
+++ b/meta-yocto-bsp/conf/layer.conf
@@ -1,12 +1,3 @@
-# We have a conf and classes directory, add to BBPATH
-BBPATH .= ":${LAYERDIR}"
-
-# We have recipes-* directories, add to BBFILES
-BBFILES += "${LAYERDIR}/recipes-*/*/*.bb \
-            ${LAYERDIR}/recipes-*/*/*.bbappend"
-
-BBFILE_COLLECTIONS += "yoctobsp"
-BBFILE_PATTERN_yoctobsp = "^${LAYERDIR}/"
-BBFILE_PRIORITY_yoctobsp = "5"
-LAYERVERSION_yoctobsp = "4"
-LAYERSERIES_COMPAT_yoctobsp = "blacksail"
+LAYERNAME = "meta-yocto-bsp"
+LAYERVERSION = "4"
+LAYERSERIES_COMPAT = "garburn"
