Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28575.1796027594310894991
 for <poky@lists.yoctoproject.org>;
 Mon, 30 Nov 2026 00:33:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=1HJfR62M;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id CA1501A1884
	for <poky@lists.yoctoproject.org>; Mon, 30 Nov 2026 08:33:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 980B86007C
	for <poky@lists.yoctoproject.org>; Mon, 30 Nov 2026 08:33:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 27C0411EA1020;
	Mon, 30 Nov 2026 09:33:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796027591; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=mDyCHi4CWdBCVxqRnk6zTh5LkfmTn8ueKKGKZxuwy44=;
	b=1HJfR62MlFpXBUMsm1OMzTUAmljw0cjO9M+RNlFPt2N5j6zlySPRfKZfZATcOI36vvhjdL
	lgMQz5v+Kj+evUya+zu6OhFk8jL4NWkTGPsZE/pf7fsWDDiDQbX/gXnOLwN/MHbaCBj6Fl
	iqYqaYFl1A+ydC+K6/aSJhJHjKTYUrdC4hirGTaccd+blC4cqBUpGpTc7lNVXRBr8fUqbV
	6dA4/nziEezuTftQQn+b9xoc7lx5i3TwswyVCHLOErxLPni9NLqXVovNf1Euq3Zed49uQ9
	hCWI8cl8i7LWjwXxmsoaxSEemihpY75Tf4KbTW+HgMosVF+Dxql18q1o3fYjTA==
From: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Date: Mon, 30 Nov 2026 09:32:59 +0100
Subject: [PATCH] poky.conf: Update the list of sanity tested distros list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-mathieu-add-ubuntu2610-v1-1-8cc123e66a67@bootlin.com>
X-B4-Tracking: v=1; b=H4sIALo0DWsC/x2MQQqAIBAAvxJ7bmG1kOgr0cFyqz1koRmB9Pek4
 zDMZIgchCP0VYbAt0Q5fAFVVzBv1q+M4gqDJm2Uagh3e23CCa1zmKbkr1QEYauIdGdm07UaSnw
 GXuT5x8P4vh8NsmUlaAAAAA==
X-Change-ID: 20261130-mathieu-add-ubuntu2610-4100286c6842
To: poky@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796027588; l=1186;
 i=mathieu.dubois-briand@bootlin.com; s=20241219; h=from:subject:message-id;
 bh=BQeAbJEpbDCUw8JMuf1XIZ07Xoi0K3zPwUdTLkykEds=;
 b=NgFGnJf4oItFxt1MioyuVY+XD17BPvG8uvt6ABm19tGWxjyYKcXfkJj7vufyEcx23R4E+dJir
 VBv+oACKk8gDC6mpgevUNmPJUCinrXpDWo6SBN8bw8pBGQyiEezF5kq
X-Developer-Key: i=mathieu.dubois-briand@bootlin.com; a=ed25519;
 pk=1PVTmzPXfKvDwcPUzG0aqdGoKZJA3b9s+3DqRlm0Lww=
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <poky.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <poky@lists.yoctoproject.org>; Mon, 30 Nov 2026 08:33:24 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/poky/message/14006

OpenSuse Leap 16.1 and Ubuntu 26.10 were added to the autobuilder a few
weeks ago.

Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
---
 meta-poky/conf/distro/poky.conf | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-poky/conf/distro/poky.conf b/meta-poky/conf/distro/poky.conf
index 59395b990f85..34069fba175b 100644
--- a/meta-poky/conf/distro/poky.conf
+++ b/meta-poky/conf/distro/poky.conf
@@ -37,6 +37,7 @@ SANITY_TESTED_DISTROS ?= " \
             ubuntu-25.04 \n \
             ubuntu-25.10 \n \
             ubuntu-26.04 \n \
+            ubuntu-26.10 \n \
             fedora-43 \n \
             fedora-44 \n \
             fedora-45 \n \
@@ -45,6 +46,7 @@ SANITY_TESTED_DISTROS ?= " \
             debian-12 \n \
             debian-13 \n \
             opensuseleap-16.0 \n \
+            opensuseleap-16.1 \n \
             almalinux-8.10 \n \
             almalinux-9.8 \n \
             almalinux-10.2 \n \

---
base-commit: 6ee74fbbe3a36dabb7f8f85ee10691eaf8aa3252
change-id: 20261130-mathieu-add-ubuntu2610-4100286c6842

Best regards,
-- 
Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>

