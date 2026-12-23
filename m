Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6011.1798011728423992381
 for <poky@lists.yoctoproject.org>;
 Tue, 22 Dec 2026 23:42:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=Va1raUMz;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: qti.qualcomm.com, ip: 205.220.180.131, mailfrom: xinlon@qti.qualcomm.com)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7I4xJ2087577;
	Wed, 23 Dec 2026 07:42:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=IsLJsfJEr/aB4Gr3EcnkJ4f1boUlisZTMHe
	OVROEMjQ=; b=Va1raUMzKK5g1wDp2Rl8jffHgyukavtOEkqYK8iT6FRiMph0c1s
	daiQsEc+V/srvA9mK6C8rZbUb/Y68kE4xDPAUmnlL6VOeiRlJfOPF9lzXnm1AfnP
	FPvqSs/MAp2BAeAkj1nt0Xsgvvjch30j46XjbRdvFn+qw7Md2iJZaUFhL5plzgd/
	FkxD2YmJUmKfsAixB2n8TdOF/N5ruVQWaGfahK51EVrt2/nwHW3Eu/lhLXKRpMbD
	Hp++l4Q+EPnK5BtHddJSv6P4vSMcmkbyDVNHXNIBTwyZzNccF4aoZgBYnPd1CVf1
	zgXfMJrC0K8WLndetDoyGjk/NfCk1TDEKdg==
Received: from aptaippmta02.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com [103.229.16.4])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9st828a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 07:42:04 +0000 (GMT)
Received: from pps.filterd (aptaippmta02.qualcomm.com [127.0.0.1])
	by APTAIPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7g1Gt2472911;
	Wed, 23 Dec 2026 07:42:01 GMT
Received: from le-cd01-lnx.qualcomm.com (smtphost-taiwan.qualcomm.com [10.249.136.33])
	by APTAIPPMTA02.qualcomm.com (PPS) with ESMTPS id 6BN7g05l2472891
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 07:42:01 +0000 (GMT)
From: Xinzheng Long <xinlon@qti.qualcomm.com>
To: poky@lists.yoctoproject.org
Cc: Ross Burton <Ross.Burton@arm.com>, Mikko Rapeli <mikko.rapeli@linaro.org>,
        Shoudi Li <shoudil@qti.qualcomm.com>,
        Xinzheng Long <xinlon@qti.qualcomm.com>
Subject: [PATCH v2 0/2] genericarm64.conf: Qualcomm Hamoa IoT EVK firmware
Date: Wed, 23 Dec 2026 15:40:41 +0800
Message-ID: <20261223074044.387538-1-xinlon@qti.qualcomm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyOCBTYWx0ZWRfX6cqwjYUXBtHd
 8UWQmRYEMfYjJfpAW3bCROG6lPyoazuibdb6tRSLXu9QN0RuwhHECkTFyFAJloNk2KsUY5NrjxG
 fcIeVfbCTSNEQUtJ4YAL/+r4VMxpDVg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyOCBTYWx0ZWRfX0SFLqUJT2ZPj
 pDG51Ya1O06yFDvKdJYU/nAo+cCL/nOZex44CXF3WD9gkRCUk2i5tJ4ZTkkk1TRUVoPex2zAA0R
 YUEJ8KlOqkbzrVzzk2/sszdDaoz+cydMFA/gLvOA3Qsa6gypw7ZVkesY94V52Y7SkN9ay5Pb+Yt
 mE8/y3ptJcfVD7W7aTeyW/kasFjNUa8+ALdOO/JVJXVXUd4J6sDHF6pla0V70XfEEsbTTB9cQ0b
 ZT6vqDTWnZN1nx0kXc73zrSAOORsy1mfJNfkjRR9wIKWydNHoUdM0D2nqcP2VKEyzpMO4czwwhI
 Hw1C6EHkoob4ZmEu9zerH9jWh8kOl+BcFDSKfVXZ1fGixYgXfDIQBIkaCERUtlb6ZleNiultism
 g18TjANTLOiNvslV+OBpVJr7Q57hVLCCMSBpY5/PZcV9LNJMWNaBdMF6zu+GyrI9u8xm2vfTCfY
 8eq1OuCOhkwCaIzjqCA==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2b7b4c cx=c_pps
 a=nuhDOHQX5FNHPW3J6Bj6AA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=MAA1X9rETio2SNe0NVcA:9
X-Proofpoint-ORIG-GUID: vP6X2DS6JC_SA5vOGT8UPgZgfWoMt0El
X-Proofpoint-GUID: vP6X2DS6JC_SA5vOGT8UPgZgfWoMt0El
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230028
List-Id: <poky.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <poky@lists.yoctoproject.org>; Wed, 23 Dec 2026 07:42:12 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/poky/message/14016
Content-Type: text/plain; charset="utf-8"

Install the firmware needed by the Qualcomm Hamoa IoT EVK (X1E80100),
including WiFi, and raise INITRAMFS_MAXSIZE to make room for it.

v1 did not reach the list as I was not subscribed yet, sorry for the
noise. Mikko reviewed it off-list and asked for WiFi to be included
together with a larger INITRAMFS_MAXSIZE, which is what v2 does.

Changes in v2:
- New patch 1/2 raising INITRAMFS_MAXSIZE from 350000 to 400000
- Patch 2/2 now also installs the ath11k-wcn6855/ath12k-wcn7850 WiFi
  firmware; Reviewed-by dropped since the patch changed

Build-tested core-image-initramfs-boot for genericarm64 (poky, master):
the initramfs is ~367 MB with this series.

Mikko also suggested a genericarm64 specific core-image-initramfs-boot
bbappend that drops firmware and kernel modules not needed to mount the
rootfs, which would avoid hitting the size limit again as more Qualcomm
boards are added. I agree that is the better long term fix; it could be
done as a follow-up.

Xinzheng Long (2):
  genericarm64.conf: increase initramfs size limit
  genericarm64.conf: install Qualcomm Hamoa IoT EVK firmware

 meta-yocto-bsp/conf/machine/genericarm64.conf | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

-- 
2.43.0

