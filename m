Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15092.1795516984517842711
 for <poky@lists.yoctoproject.org>;
 Tue, 24 Nov 2026 02:43:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linaro.org header.s=google header.b=HKl0Z6lm;
 spf=pass (domain: linaro.org, ip: 209.85.167.54, mailfrom: mikko.rapeli@linaro.org)
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c1479a959aso3169634e87.2
        for <poky@lists.yoctoproject.org>; Tue, 24 Nov 2026 02:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1795516982; x=1796121782; darn=lists.yoctoproject.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=og2Tm+0kJAQsQ4jqFUanoSIzKDz5quOm+KsEelnG3Dg=;
        b=HKl0Z6lmVyhSptS1Fp6mlvsG9kNNJQk/yFaKag+3V0B2kpmKUwAwdwZquVOzbYQz2a
         CkQsmnrCMp4sJaQmu2/7w02ROb49n+VqFkHSN3Dcv5FGTz9nimW5YSnWcjcthirFC6F4
         y7G4I9jN1FfkTWFz4yQFTOYYM76+mVlHl3An5AkhwI+33aFNplBbkGjms5bi5I01qOS5
         epZ10y+rbRC0ZXZYuuzSTYtLzTMZky9YZD2J+Cq7aGt/LZWdlRi6GK5usxYVJji6aJSx
         g2TKFxrEmD4sUPnjGqgxYBA6G+BgzYMHfDN7GYlpg8r83/3v6JU+KoMtTdRZvzONXPP/
         AlOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795516982; x=1796121782;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=og2Tm+0kJAQsQ4jqFUanoSIzKDz5quOm+KsEelnG3Dg=;
        b=fY/aOa3ka/+NB55WnVRMvzCctCs9DW4h/0clYg5BHti6uO5JPw5NIJRE87JnicJ5Ol
         J05B/q0FIWw53pGCmIhWCPq8q79T7kbrnBkhTEJon+jz+IGolBNnQKn/lORoFcTTxRBt
         LddqoLsCs8O7+cP38E43Q7W/6vg+ylG3tnPifCLe+v0ju+IjT5xW4lh3zInepinQPrhv
         G5/J8/NUb3EK0chW79lWyEtOpVpIK0VQkJfuuMS2w/T95xLj1HheY8SIWpTmJD117N5w
         IL/h0R9I+XOXCpbMigzXDFMSO7Ly6dl6fuU0hrqJuq8mDEV+8PkqqwDDyktmBenWPcn7
         Guwg==
X-Gm-Message-State: APuU4Z+30GvDrN9y5gyrFO1aN09i6IRn/7tftpi87Pv4JvJt/Q6xWH7p
	jm+eDbDEttSTxHRSGhyUYhtadywu3u3I5VeIbwJnLnCfMYwa9B9BlKQoPUMrk/QgkCQ=
X-Gm-Gg: AZFdTZdNiICJ/ZGV0Hi2mpMIpWnje4WS3aEVi4UeU/PHZf8GqWhlc/9a2RBLKWNmxX3
	RMLf7BElob/YIAMu2/18ZiV9FMHBfhgmExUYXdQIZJMXx/hPcu5A43a01Fsj6+ysAJxER3sS5h7
	tDqD9/+AM+3ljvR8SFqe1OFdtTSaB6h9vrUHsiFLAw6hjwYhZW+MxvJw+zS52C1UrEM06Unp2o9
	eUhLeAEhXvuobXcJLP4b6XewFpQzBfKMOWKEfHH9QP07nyiXvG0eny8b6t6gnDiDrP+nKhUhZg7
	uiyNeGs8Z2y0vYHmZz9MylLE2vaiCbRC5tLnhSyTJUgUnwTb5Pz3wsfxk07EBXg2r2qqEgOWSyO
	cpe7TZs3ucMNNhYE2YNWtncRBeVahJdc+KhCQSmeQAdNLM8Q2sOR37RaZwCCwr6V5m2jFmWEPac
	tkuVef9c7Rwyzoyu4ARM+0aG9gClF9TVG4+sgyWjlP80ISG3QnCI9QxxgNp1bck4EfpT/YYwhec
	jTW/zhChry1RcQQKwR45W55WlLI9ac7mjTSEkpzam/Vkv6x5DPU8xU4yl245zzmq66XPXM/ueF9
	cdrnSnMq/ir+6zanJMxpEvT5MAPeYCUbVXjFgg4FBGeMhBx7ZChpNqFk
X-Received: by 2002:a05:6512:3503:b0:5c1:4a42:fb07 with SMTP id 2adb3069b0e04-5c1bc84b95fmr4210140e87.64.1795516982194;
        Tue, 24 Nov 2026 02:43:02 -0800 (PST)
Return-Path: <mikko.rapeli@linaro.org>
Received: from nuoska (78-27-71-225.bb.dnainternet.fi. [78.27.71.225])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd06432asm3828387e87.69.2026.11.24.02.43.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 24 Nov 2026 02:43:01 -0800 (PST)
Date: Tue, 24 Nov 2026 12:43:00 +0200
From: Mikko Rapeli <mikko.rapeli@linaro.org>
To: vpuar@qti.qualcomm.com
Cc: poky@lists.yoctoproject.org
Subject: Re: [poky] [PATCH] genericarm64: add ttyMSM0 serial console
Message-ID: <awVqNMgLaPYNYqRg@nuoska>
References: <20261124102708.1431357-1-vpuar@qti.qualcomm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124102708.1431357-1-vpuar@qti.qualcomm.com>
List-Id: <poky.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <poky@lists.yoctoproject.org>; Tue, 24 Nov 2026 10:43:09 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/poky/message/14003

Hi,

On Tue, Nov 24, 2026 at 03:57:08PM +0530, Vivek Puar via poky wrote:
> Some platforms using the MSM serial driver expose the debug UART as
> ttyMSM0. The genericarm64 SysVinit image does not currently start a getty
> on this console, preventing access to the login prompt even when ttyMSM0
> is selected as the kernel console.
> 
> Add ttyMSM0 to SERIAL_CONSOLES so sysvinit-inittab creates the
> corresponding getty entry.

AFAIK this kind of changes have been rejected in the past. Instead there
were requests from Ross to implement dynamic tty detection also on sysvinit.

Since this detection has not been worked on we have changed testing focus to
systemd variants where tty auto detection works out of the box. These variants
are default "nodistro" with INIT_MANAGER = "systemd" and "poky-altcfg" distro.
Latter is sadly picking up the older available 6.18 kernel which may not be
suitable for all HW targets.

Also, non-existing TTYs in SERIAL_CONSOLES may have negative effects with systemd
as well when systemd waits until timeout for these devices to appear.

Cheers,

-Mikko
