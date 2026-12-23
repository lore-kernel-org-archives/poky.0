Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5979.1798011741071220807
 for <poky@lists.yoctoproject.org>;
 Tue, 22 Dec 2026 23:42:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=LROPgnjv;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: qti.qualcomm.com, ip: 205.220.180.131, mailfrom: xinlon@qti.qualcomm.com)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41D0u3122892;
	Wed, 23 Dec 2026 07:42:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rF2kMsjst5x
	cmGLO7h6xWAWljNJhJ0xl0desdBu12zY=; b=LROPgnjvKkMP5o6M1/gVDpsbrpl
	qSnv4xIWHQqxBnpJNVzljY41mDUrLXpKKAjeMZ7LOjA8dddWzmRK1vkV+B/qsoaz
	JHmGsWhKaUzLIdIt5qahhcnY0c6N3vjw7r6KW53oyfQInKEXUU6D+4FYz13XZ2px
	+hY9hugcX9wgjg7Jkojfx+ilTha+sKQBnfpe0ve/3+QNMLgxbJ2o/xt8s7u27zs+
	kWo+2m1xeqYx5flhaRrndkUPAvoKRsnM/ijf7LlstJ1Gz82+BiLuwEmdZpxbVBWJ
	rHdUCTlPdIlOuLF7Bf02E1KCCkpUJn5p3VU+thybijydF2+KIPktDso3RYw==
Received: from aptaippmta02.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com [103.229.16.4])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp1c9m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 07:42:16 +0000 (GMT)
Received: from pps.filterd (aptaippmta02.qualcomm.com [127.0.0.1])
	by APTAIPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7gEG52473009;
	Wed, 23 Dec 2026 07:42:14 GMT
Received: from le-cd01-lnx.qualcomm.com (smtphost-taiwan.qualcomm.com [10.249.136.33])
	by APTAIPPMTA02.qualcomm.com (PPS) with ESMTPS id 6BN7g05m2472891
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 07:42:13 +0000 (GMT)
From: Xinzheng Long <xinlon@qti.qualcomm.com>
To: poky@lists.yoctoproject.org
Cc: Ross Burton <Ross.Burton@arm.com>, Mikko Rapeli <mikko.rapeli@linaro.org>,
        Shoudi Li <shoudil@qti.qualcomm.com>,
        Xinzheng Long <xinlon@qti.qualcomm.com>
Subject: [PATCH v2 1/2] genericarm64.conf: increase initramfs size limit
Date: Wed, 23 Dec 2026 15:40:42 +0800
Message-ID: <20261223074044.387538-2-xinlon@qti.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223074044.387538-1-xinlon@qti.qualcomm.com>
References: <20261223074044.387538-1-xinlon@qti.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2b7b58 cx=c_pps
 a=nuhDOHQX5FNHPW3J6Bj6AA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8 a=uiC1MC8TI8BObwFDrj0A:9
X-Proofpoint-GUID: VCvX5n2GbB0RG4BIt06iwEQgjEFnEe3r
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyOCBTYWx0ZWRfXwJGWizfOQ1Ad
 p0kM1GscZMEP1XCQ4jwlA0UNMtvzpBkn7e78hEJxEbCsBOvnz0z01CvyLwEfRw52hAwhq5h1V3E
 IgHIJO7gqstvttu6NQ/hBbBDOAZJSaE=
X-Proofpoint-ORIG-GUID: VCvX5n2GbB0RG4BIt06iwEQgjEFnEe3r
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyOCBTYWx0ZWRfX7SlvwNTJxTir
 oaLTu/1ditSozKYIkinCW7ixs/BaXhh3pZsWrysn+zlXWwjRqVpF1qWq2k3ZLGsFPj3MdwK3aVQ
 czr3GhvgOO2qvHRxRdtGRNtO5f+o3tA2Lpu0axtjyv2e9WS3G8bJkOQf8LOM/PUYW0h0v/ovCf9
 oh8Elz7geAmx9lshiz944A/G9I6wQN/RSwlq+DrArJFg1LqKOw+2GjDId/FWh7Lm+hTsqSBGA/i
 4B/hhvLgkg668DPgI8ItBE3jA+16XsD++Hw+8M9JnTHHG98gmQa7M0fHh6xYBkkQlMGggru4pA6
 AgYGLoxL89jSs1Rvp69hTI4dTxR/kfIl1OLeQmXCz/Zj/8Ximifo4m3JcaE9DmGZuVR3UZhHGNh
 5hmwT2k4zMjsLA7sv9IEYjXiauYxo3ZsMFt+f5qOqBXbQg6KmSNkZ5F57aT1yXkfdYzdghCSV6T
 5kLBA6sLIEtCVS/q9mw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230028
List-Id: <poky.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <poky@lists.yoctoproject.org>; Wed, 23 Dec 2026 07:42:22 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/poky/message/14017
Content-Type: text/plain; charset="utf-8"

Make room for the firmware needed by Qualcomm X1E80100 based boards
like the Hamoa IoT EVK, including WiFi, which would otherwise push the
initramfs over the limit.

Signed-off-by: Xinzheng Long <xinlon@qti.qualcomm.com>
---
 meta-yocto-bsp/conf/machine/genericarm64.conf | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-yocto-bsp/conf/machine/genericarm64.conf b/meta-yocto-bsp/conf/machine/genericarm64.conf
index e10bec94..617837b4 100644
--- a/meta-yocto-bsp/conf/machine/genericarm64.conf
+++ b/meta-yocto-bsp/conf/machine/genericarm64.conf
@@ -29,7 +29,7 @@ MACHINE_EXTRA_RRECOMMENDS += "\
     linux-firmware-qcom-vpu \
 "
 # increase default size since we install a lot of kernel drivers and firmware by default
-INITRAMFS_MAXSIZE = "350000"
+INITRAMFS_MAXSIZE = "400000"
 
 # Use an initramfs and populate it with the kernel modules and key firmware
 INITRAMFS_IMAGE ?= "core-image-initramfs-boot"
-- 
2.43.0

