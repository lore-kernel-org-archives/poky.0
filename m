Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6018.1798011744027467190
 for <poky@lists.yoctoproject.org>;
 Tue, 22 Dec 2026 23:42:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=iYeL2sQP;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: qti.qualcomm.com, ip: 205.220.180.131, mailfrom: xinlon@qti.qualcomm.com)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41Cjj1349481;
	Wed, 23 Dec 2026 07:42:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=lJqWG6H/tbQ
	ePL0OwooAvF/ifgiXa9AaGntz4oZM8F0=; b=iYeL2sQPCx+PniyjeMNwq3Bb+Hg
	ics1hbFiEcFbMlLVdfwvE5zxpex0vS73ZmprG8hNfaS0SZqO2jjYgKdKvy0mR/Fi
	v7vYTT6sU7iJz/equndtVleGSCLPGfuiBDA6oq8fyTV5e04F7avE4zMQ7JtOAGhp
	i3/abdyITRTQnbZbp+euOm+mW+xCGlVpfSif1Y0R5FFWb7tActcjOOh2uBie17uo
	OOARU6fXXQW6DNq2gHJgALhgRa5hSWeI+cWdWXGs8KflZbjpBxGWB6kz7Xj9d1Sq
	DWDqJCWw+dVSDVaSO4UvHddGvsEfAFQ81dOdcR4bwKK0K0xEBGkRhTfcJ7Q==
Received: from aptaippmta02.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com [103.229.16.4])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bg9y3v-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 07:42:19 +0000 (GMT)
Received: from pps.filterd (aptaippmta02.qualcomm.com [127.0.0.1])
	by APTAIPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7gHZF2473025;
	Wed, 23 Dec 2026 07:42:17 GMT
Received: from le-cd01-lnx.qualcomm.com (smtphost-taiwan.qualcomm.com [10.249.136.33])
	by APTAIPPMTA02.qualcomm.com (PPS) with ESMTPS id 6BN7g05n2472891
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 07:42:17 +0000 (GMT)
From: Xinzheng Long <xinlon@qti.qualcomm.com>
To: poky@lists.yoctoproject.org
Cc: Ross Burton <Ross.Burton@arm.com>, Mikko Rapeli <mikko.rapeli@linaro.org>,
        Shoudi Li <shoudil@qti.qualcomm.com>,
        Xinzheng Long <xinlon@qti.qualcomm.com>
Subject: [PATCH v2 2/2] genericarm64.conf: install Qualcomm Hamoa IoT EVK firmware
Date: Wed, 23 Dec 2026 15:40:43 +0800
Message-ID: <20261223074044.387538-3-xinlon@qti.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223074044.387538-1-xinlon@qti.qualcomm.com>
References: <20261223074044.387538-1-xinlon@qti.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-ORIG-GUID: U6BP1gDd9goQ7AVpD4vB7Zel5p2WrcDl
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2b7b5b cx=c_pps
 a=nuhDOHQX5FNHPW3J6Bj6AA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8 a=3b85UEpt_YpLqF5nWCMA:9
X-Proofpoint-GUID: U6BP1gDd9goQ7AVpD4vB7Zel5p2WrcDl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyOCBTYWx0ZWRfX+BXwUUkDeyYM
 xOoCGNEm4sYRMpf4ksyNymAg8Ocognba0u1gt03Iwhx9izk4GN3sBgwZ/jHifXyNCByeJel7RVY
 mFvl9byoJV96tWKmHAM/XCRA5hrKkV8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyOCBTYWx0ZWRfXxApXr+PHwlo2
 wwkx22tzrnxsC61yLdGTw9fKj4sYhlHaGRKJbHW0ep3G2rSC/+960tEfaAKkUYVjVGpVGXzeZ0U
 tkA5yX10LrnHmQHvqGFoZ9nxpQcgaB+OI8HhDl9b91V+aAXoqT3z8sbrh7MsALcfmhqvim+QPvz
 +HWYS8y2+Pubads/wBm+2w3APbRJAZ7OPa924xUPX0dsQg9z9LBxs2R50njPf2h+mesBI/+fMBG
 6pLQ0//KFacEFTRK9Mq291HEkHqjruR7BYd8qHhItWTIE+amqEcrBlF1NxflMQ52XJk/9367/B7
 veEQeamtJ12H+b2OSTBTes3w+Ngs3tMj7K5pZHK+A0ThhFlJMgxlU0iAG4cWXtdW2fWUOdeOLKo
 8JR0SOnSGwK3uUfYbkoe3cOaM409qVdv8gJ8py8/LslvsOhQYOnpaOfI53OC/KpuonkV1af6FMQ
 8W1AVtwB6wn2ZdfHRfw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230028
List-Id: <poky.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <poky@lists.yoctoproject.org>; Wed, 23 Dec 2026 07:42:32 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/poky/message/14018
Content-Type: text/plain; charset="utf-8"

Based on meta-qcom packagegroup-hamoa-iot-evk.bb.

The ADSP and CDSP firmware also has to be in the initramfs: all kernel
modules are installed there, so qcom_q6v5_pas probes before the rootfs
is mounted and remoteproc fails to load the firmware (-ENOENT) without
retrying later. Without ADSP, pmic_glink and UCSI do not come up, so the
USB-C ports stay in device mode and e.g. USB Ethernet is not usable.

Signed-off-by: Xinzheng Long <xinlon@qti.qualcomm.com>
---
 meta-yocto-bsp/conf/machine/genericarm64.conf | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/meta-yocto-bsp/conf/machine/genericarm64.conf b/meta-yocto-bsp/conf/machine/genericarm64.conf
index 617837b4..fb6e501d 100644
--- a/meta-yocto-bsp/conf/machine/genericarm64.conf
+++ b/meta-yocto-bsp/conf/machine/genericarm64.conf
@@ -26,6 +26,11 @@ MACHINE_EXTRA_RRECOMMENDS += "\
     ${@bb.utils.contains('DISTRO_FEATURES', 'bluetooth', 'linux-firmware-qca-wcn6750', '', d)} \
     linux-firmware-qcom-qcm6490-audio \
     linux-firmware-qcom-qcm6490-compute \
+    ${@bb.utils.contains_any('DISTRO_FEATURES', 'opencl opengl vulkan', 'linux-firmware-qcom-adreno-g705 linux-firmware-qcom-x1e80100-adreno', '', d)} \
+    ${@bb.utils.contains('DISTRO_FEATURES', 'wifi', 'linux-firmware-ath11k-wcn6855 linux-firmware-ath12k-wcn7850', '', d)} \
+    ${@bb.utils.contains('DISTRO_FEATURES', 'bluetooth', 'linux-firmware-qca-qca61x4-usb linux-firmware-qca-wcn7850', '', d)} \
+    linux-firmware-qcom-x1e80100-audio \
+    linux-firmware-qcom-x1e80100-compute \
     linux-firmware-qcom-vpu \
 "
 # increase default size since we install a lot of kernel drivers and firmware by default
-- 
2.43.0

