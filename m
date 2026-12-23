Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5664.1798009798351660437
 for <poky@lists.yoctoproject.org>;
 Tue, 22 Dec 2026 23:09:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linaro.org header.s=google header.b=d6OHjaa5;
 spf=pass (domain: linaro.org, ip: 209.85.167.42, mailfrom: mikko.rapeli@linaro.org)
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c5a4012fd2so1080384e87.1
        for <poky@lists.yoctoproject.org>; Tue, 22 Dec 2026 23:09:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798009796; x=1798614596; darn=lists.yoctoproject.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8ZXDwYVFug1z7lZVqaLcY908o/fsfN7yJVawZdc868c=;
        b=d6OHjaa5xxfzktN1EhvML+7EIPaRfeh1oNMGTa7peqf45bj0ZesSSD9aOCJlOWTQQx
         iGv0GT9p5ckoEF/lpZzgJoZVjiWZFULQrQ+tzXebeahA/O7TcADkCq1xiTqFxtGDHkNs
         jwUclPvVEaOeD+p0iVyAOTr1WpMcEGry/FxE+uX8IE6ku1PESWTrjFw5XoW6o5LFXXiG
         6AFMz5ssAQQ+Q/d3k8oGi/p0fqC0p0kabvZi8MJh7kdR932Dl9iKN7BFjt+ivqkJkUoG
         OwdkxDkPzT0z4C12+BCNaiSY+eAsMsHAL4ktOgqo2v+sPgET0RLmrFSIotEoQAqL6fc5
         AXSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009796; x=1798614596;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ZXDwYVFug1z7lZVqaLcY908o/fsfN7yJVawZdc868c=;
        b=EVDu66R/As+58dviuNLaZ1HSNnOhYd8MHXlSWoANeNyDtcYtXiyyPtOQNMeab+NcKL
         BqneNPbSr4k6+GEUDfVAuMsMql3QDgECltUkx9QXMmVb9X7A9vnc3ditIcvvgKVrt5aU
         zCUWgRuDmITsIEhlQL1+ketRsxpRc/yI5x3ie1tyxCJ4VBE7COnSc9cvRFXxTqS+9rSC
         Zxs21LAtLPjYaD6if+Ko5CVIpKc50g2J1odEC1gmU//xZHn74m1YvdLyrwanlB1kUvQ8
         FNFNqgBDARHTl/yqSIuF9m59PibZNlgFk5723RGnjRBhNiulQVvt7Aes2Z87SmdceHGB
         mOhQ==
X-Gm-Message-State: AB4q+uGs/AAI2tuDsExcvwFPh1kB861M47nzaTG9W6TujrErC2UR2HpN
	wP3WoVXjALA97l1cxOSzdAa+simZ6o1EVns5XxVND2R5IIgdGDHo/jIjYZV5NhSW6ms=
X-Gm-Gg: AZFdTZesEnUKxNUEVQLinkWJr31RkOfswOXs4myKVL3Hdg/C0OP/p0JraP6m3TPWN4K
	zRjPUOougORjityQIPn3Ay6vNCQVdaeEHgAd+shfLIOCSP5jX8/bAN1aaZzm+H/HwF5Wfg9VQb+
	ihiUUtfP+ZFElS41eRJ00Hh3Ca7QcKTKFHbAZcMWZoDWxQeq7hCcAiU2tv2r6jYPOv9OmVtzkQq
	m/FOSTKFvDXeqE8n4IS+bsxG9jdLwSkd+zKi3JT9OP6iNGUps/s7TMAJNmzbTZT8FlVVoipV0Yy
	1WfBTz7wsVxP+4mn2Ir4ghMejsPggJa3823DSQf4uNKfXeHYb2uTFOm26067CgLI8v4lYOe5pg/
	xytP/q3Hz3Cx31Wvy67775uXJX4Goc1f4xDJdxnadancePestNWbISepeCIG5z78SvieoaOa6qd
	gqXab1UqRd4UIcrYnq7n8vTvJIG05lCew+oHfAYDXdc2boEDaBzgMzOtEJEUR2G/HrJ6MKvDGEt
	ANTg/19yuMuZzhFH1XM10cVjeu85LCIMyzBm7f6qiH2G2PpXBwdPW3OAR0b5r7t2cKbe4PYg9+V
	ZR058nsPhw6QU0QNNs1hV6j3KGbWAqYObbEwKgybP28XzJvteog2KR41ehbSq7xeieyC5KqjKyw
	lnw==
X-Received: by 2002:a05:6512:1296:b0:5c3:7b2a:f83d with SMTP id 2adb3069b0e04-5c5a3d095d4mr1068769e87.47.1798009796316;
        Tue, 22 Dec 2026 23:09:56 -0800 (PST)
Return-Path: <mikko.rapeli@linaro.org>
Received: from nuoska (78-27-71-225.bb.dnainternet.fi. [78.27.71.225])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5be2df3f1sm489479e87.59.2026.12.22.23.09.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:09:56 -0800 (PST)
Date: Wed, 23 Dec 2026 09:09:54 +0200
From: Mikko Rapeli <mikko.rapeli@linaro.org>
To: xinlon@qti.qualcomm.com
Cc: poky@lists.yoctoproject.org, Ross Burton <Ross.Burton@arm.com>,
	Shoudi Li <shoudil@qti.qualcomm.com>
Subject: Re: [PATCH] genericarm64.conf: install Qualcomm Hamoa IoT EVK
 firmware
Message-ID: <aytzws87U4Lehe53@nuoska>
References: <20261223065516.263711-1-xinlon@qti.qualcomm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223065516.263711-1-xinlon@qti.qualcomm.com>
List-Id: <poky.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <poky@lists.yoctoproject.org>; Wed, 23 Dec 2026 07:09:59 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/poky/message/14014

Hi,

On Wed, Dec 23, 2026 at 02:55:15PM +0800, xinlon@qti.qualcomm.com wrote:
> From: Xinzheng Long <xinlon@qti.qualcomm.com>
> 
> Based on meta-qcom packagegroup-hamoa-iot-evk.bb. The WiFi firmware is
> left out as it would push the initramfs over INITRAMFS_MAXSIZE.
> 
> The ADSP and CDSP firmware also has to be in the initramfs: all kernel
> modules are installed there, so qcom_q6v5_pas probes before the rootfs
> is mounted and remoteproc fails to load the firmware (-ENOENT) without
> retrying later. Without ADSP, pmic_glink and UCSI do not come up, so the
> USB-C ports stay in device mode and e.g. USB Ethernet is not usable.
> 
> Signed-off-by: Xinzheng Long <xinlon@qti.qualcomm.com>

Reviewed-by: Mikko Rapeli <mikko.rapeli@linaro.org>

> ---
> Build-tested core-image-initramfs-boot for genericarm64 (poky, master):
> the initramfs comes to ~323 MB against INITRAMFS_MAXSIZE of 350 MB. With
> the ath11k-wcn6855/ath12k-wcn7850 WiFi firmware from the meta-qcom
> packagegroup also included it is ~368 MB, hence they are left out. Happy
> to send a follow-up raising INITRAMFS_MAXSIZE if WiFi is wanted as well.

Yes, please increase INITRAMFS_MAXSIZE and include wifi support.

I would also be fine with a core-image-initramfs-boot genericarm64 specific
bbappend which removes firmware, kernel modules etc which are not needed
for mounting the rootfs. Main rootfs needs everything but initramfs not.

Upstream kernel has gotten support for multiple Qualcomm boards and SoC variants
so I presume a lot of them would need similar firmware files and the size
limit will likely be hit again.

Cheers,

-Mikko

> The ADSP/CDSP-in-initramfs fix was runtime-tested on a Hamoa IoT EVK with
> the Arm SystemReady DT ACS image, where the same issue was fixed in
> https://github.com/ARM-software/arm-systemready/pull/843
> 
>  meta-yocto-bsp/conf/machine/genericarm64.conf | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/meta-yocto-bsp/conf/machine/genericarm64.conf b/meta-yocto-bsp/conf/machine/genericarm64.conf
> index e10bec94..da761f9e 100644
> --- a/meta-yocto-bsp/conf/machine/genericarm64.conf
> +++ b/meta-yocto-bsp/conf/machine/genericarm64.conf
> @@ -26,6 +26,10 @@ MACHINE_EXTRA_RRECOMMENDS += "\
>      ${@bb.utils.contains('DISTRO_FEATURES', 'bluetooth', 'linux-firmware-qca-wcn6750', '', d)} \
>      linux-firmware-qcom-qcm6490-audio \
>      linux-firmware-qcom-qcm6490-compute \
> +    ${@bb.utils.contains_any('DISTRO_FEATURES', 'opencl opengl vulkan', 'linux-firmware-qcom-adreno-g705 linux-firmware-qcom-x1e80100-adreno', '', d)} \
> +    ${@bb.utils.contains('DISTRO_FEATURES', 'bluetooth', 'linux-firmware-qca-qca61x4-usb linux-firmware-qca-wcn7850', '', d)} \
> +    linux-firmware-qcom-x1e80100-audio \
> +    linux-firmware-qcom-x1e80100-compute \
>      linux-firmware-qcom-vpu \
>  "
>  # increase default size since we install a lot of kernel drivers and firmware by default
> -- 
> 2.43.0
> 
