Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2273.1795804627556609785
 for <poky@lists.yoctoproject.org>;
 Fri, 27 Nov 2026 10:37:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=OAcNSYqb;
 spf=pass (domain: smile.fr, ip: 209.85.221.54, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so7136078f8f.1
        for <poky@lists.yoctoproject.org>; Fri, 27 Nov 2026 10:37:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1795804626; x=1796409426; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cPFRiwkDKsCy47b37lyYIhj83xJFiID9a1lQUiDI22A=;
        b=OAcNSYqbIQjF8pvpj9URmUnFvvLiMUgxv1DwS+++rRu65mMatsG3P6+UEAxHnygYli
         qR2zDi2CNKcyNBxEJoZvX5q4NowedFKUmLnO7SyihEldvc8pWXPJGAGnMS4FfnoxTVZY
         zBO+0cJ4tZpOrT5GYfhAWb4DESEoqMCoINu3kv87cGIW9YlOvlkMLnj++hurlRbH2L5+
         s1S5jQTGKl9CtcrjOKGLXrNVhbooiwlTLOFhV7cwxkTOGpOcv2whu4UAHj85XsIPSVYY
         yK+cCYyZm7qCa7cXWe+NT0aPRi7sq6RLQlPNX3PwWuDNrIOWiYysiPsDrP9d8BkqDWw4
         GTFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795804626; x=1796409426;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cPFRiwkDKsCy47b37lyYIhj83xJFiID9a1lQUiDI22A=;
        b=xwAoGHtUsp8K5Z0aHIqyTphbY1TynWrVLwlFv2SGsTxjeWGtF/zfWxZWccibk9Le5I
         4yfUFBjCKUekHrxA+P7Dww1lhJzrYJIQv9G9pLfOz9SmazzouC1JApWoAZkTQmVn6gCe
         68RrVrpqrfmCuX11hCyUlrBri18320LvHE0e7f+VXW05PFY7loEd43L1ZnLJEjinyISD
         A98EGBsSnGHa31XWR//eywgwemBgHApoVMxkbLeHc8O4DavHzlcIBQPQRizQ1eFNzU2a
         zgDd2HtllEm3RTc++kjupta2Waa2xbqoYcGc0dYbr3EeolcQzv8nEaJjjzo+2Kp83X81
         l47Q==
X-Gm-Message-State: APuU4Z+BC6RtKrDzU59F/H/zZHUCbkm7vpCjBZ20BUGAeJTUTIZPSs5e
	x8IvVAWciQlfnNj3+H8hFjVNk3u2e1SXSsH48J1ZR0RNXAiNzg259M3alonrcuAvjjDQGa0s/9b
	DTn/qacI=
X-Gm-Gg: AZFdTZfzhAIHio3xDJ+XhimRKlTPlD3ihFBMDv02wgZ8jdKF+Guh/+/kwVaBFB2uHOy
	8d/5QMMFI63SsNNfpptKnFD1Lt+BO1ERKS+qBAcvj33EZN1kmsDRucidY7hrJbCAsxsGuZ4Jd+P
	HryyGSAbno7iaWSwau3t4eQsFXB78xqeSCdBwfW4hccTeDr/FSWBTxkImdKLoRWHZUH0QNiSrfP
	2hje3pyvPyOLdK2uIRa/TIoOXhEO/WLNZfDrugids2kjvVOPKyy8xIY7zqPn7vqOytkm3d1B4kr
	GCNuGoE4MmQudN8bo4zOGKGvykauAD3DBtqr8mlI16t0Iy3AKTG/2Ns3C2r2XjXYqEgNXok3zl9
	cpqnP0vGauVuwRC68fftQAkwzVLO7ToXlnhL4e9ntPuyuIvHBBymMx6c9RCUIEy+ajGVx0IQtPJ
	BKeaam+1PKUqiWxDejrKTalz8pEDu018AtiEVk0WypslKwsl2O75prYOEU314iAH/6UwqPUoohY
	jtvEt95JVRm/fpEMoKxHjbGGauUk1G1z9EF4b0bU85wvmgvVD2vYA9WTH4akRpYp18wvgGWXfxz
	FW8exs2UuX+Z5pFwfXFQJouHSv+wx8UJ0OlzurQHnR7LTFUQZfejK9gx3qrGhdJzbJRQd9YQ2Wd
	aAEEVrn97YBB3l4qpXYrTZyXPAVza
X-Received: by 2002:a5d:5f4f:0:b0:4a7:35af:c83c with SMTP id ffacd0b85a97d-4abb3e21218mr49176976f8f.43.1795804625492;
        Fri, 27 Nov 2026 10:37:05 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm24347092f8f.54.2026.11.27.10.37.05
        for <poky@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 27 Nov 2026 10:37:05 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: poky@lists.yoctoproject.org
Subject: [meta-yocto][scarthgap 0/1] Patch review
Date: Fri, 27 Nov 2026 19:36:49 +0100
Message-ID: <cover.1795804516.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <poky.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <poky@lists.yoctoproject.org>; Fri, 27 Nov 2026 18:37:16 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/poky/message/14004
Content-Type: text/plain; charset="utf-8"

Please review this set of changes for scarthgap and have comments back by
end of day Tuesday, December 1.

This series is the last one before releasing 5.0.22.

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

  https://git.yoctoproject.org/meta-yocto-contrib stable/scarthgap-review
  https://git.yoctoproject.org/meta-yocto-contrib/log/?h=stable/scarthgap-review

for you to fetch changes up to a3c4919934585082d03e1da5924ab075b6ccf03a:

  yocto-bsps: update to v6.6.162 (2026-11-24 10:58:02 +0100)

----------------------------------------------------------------

Bruce Ashfield (1):
  yocto-bsps: update to v6.6.162

 .../recipes-kernel/linux/linux-yocto_6.6.bbappend    | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

