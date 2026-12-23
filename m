Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6578.1798015019703970232
 for <poky@lists.yoctoproject.org>;
 Wed, 23 Dec 2026 00:37:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=L9or57a5;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: qti.qualcomm.com, ip: 205.220.180.131, mailfrom: xinlon@qti.qualcomm.com)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pNZV3637721;
	Wed, 23 Dec 2026 08:36:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=9Rgeyru52WU
	25OWPsY7tEZSgj2KB4WwWtQXGNBc3VvE=; b=L9or57a56h+HA4T+hZjDI/8ppjW
	Qe0jtmjSFHm+qKomo1wcA5nXwmkpNIyp7z/jyjsIQFQdbB0u8E0r/dN8gRwehjFm
	NfIUEG2HWSHapKJtsMgkMnyLh1xpqLEbe/AOR8mPtrvBmEqLViNcI2D8wT/vvd62
	scPv3MEnuA32WgZy4hz3ip0mFrAkRtoWYf6V77mhMuFnwkcvI4bv8cduBD8TlSs9
	/0m6h7MTB96me4zVh33Ak+Nyc8DSN175qQjdRj7U47F3MoIYWanB7SwM4IzC12hR
	dwz3ahYa8U3hIllDYwFhbW0BuuAoARwDy9dEoGo54CIY3gJq1SLJDwihiPg==
Received: from aptaippmta01.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com [103.229.16.4])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp1j06-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 08:36:52 +0000 (GMT)
Received: from pps.filterd (aptaippmta01.qualcomm.com [127.0.0.1])
	by APTAIPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN8aoho2523157;
	Wed, 23 Dec 2026 08:36:50 GMT
Received: from le-cd01-lnx.qualcomm.com (smtphost-taiwan.qualcomm.com [10.249.136.33])
	by APTAIPPMTA01.qualcomm.com (PPS) with ESMTPS id 6BN8and92523134
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 08:36:50 +0000 (GMT)
From: Xinzheng Long <xinlon@qti.qualcomm.com>
To: poky@lists.yoctoproject.org
Cc: Mikko Rapeli <mikko.rapeli@linaro.org>, Ross Burton <Ross.Burton@arm.com>,
        Shoudi Li <shoudil@qti.qualcomm.com>
Subject: Re: [PATCH] genericarm64.conf: install Qualcomm Hamoa IoT EVK firmware
Date: Wed, 23 Dec 2026 16:36:47 +0800
Message-ID: <20261223083647.522099-1-xinlon@qti.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <aytzws87U4Lehe53@nuoska>
References: <aytzws87U4Lehe53@nuoska>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2b8825 cx=c_pps
 a=nuhDOHQX5FNHPW3J6Bj6AA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=MLCOe_Ilx4CvKGKqFGIA:9
X-Proofpoint-GUID: t-onDgd0o-o2IMKaVcC7ttWYls-fZjeJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX65nWdkFbfcqn
 gTgZNBDVMrmLeYBrhgqkFC0rYq+NEIzlK7OpayxHp3ePENdOkP8/19ZDVFvrYFATPNPqyhgOZTY
 w/K8ruNGe2NX9xGEK5bm+8GsVhEh/gI=
X-Proofpoint-ORIG-GUID: t-onDgd0o-o2IMKaVcC7ttWYls-fZjeJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX+CfMIrA8QQxo
 oUD+PMUNTfxwuHaLwJTkKCh4CDljizHpc4N6R+QwT8FSYYZepaVX8Fv9IkHNj85771DcLiV4c8I
 YfqNdj/VK8msyqDpkyBTWiNLt6bWc+M4bHswt+Mx2kFIpv3VTtgFbcrq46GE/crxIxusv8whgiM
 y1FoS4PoGaWnP7HlTfxmH2dom44xqvhSI2PB8WnaIFM/+GWHEa4J9PhLypURuKzl3piWqWgCoFp
 vtUtnS3AUlhv9O6xKewJ5G7CzysBOQa25QP1Hpk8i7JkeG8YeQqn6lgB8+1D6TkbXZWJa3qaslr
 zzPr1SsBtJnj/jJ2gO+P9ta15/UvA1vbgbq31E/mnR06fFZNGnRYGWYES5CyxC2h4FFrFJ7IT37
 laOKBICNdUT57msJ/U0WGfsRWXgplskrgm9CtbC5Y4IEd+OwTuMPGEik0hqHDia8EzcL+1vB8fQ
 fGPyxdVYAys+ZoEDeGw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230032
List-Id: <poky.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <poky@lists.yoctoproject.org>; Wed, 23 Dec 2026 08:37:04 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/poky/message/14019
Content-Type: text/plain; charset="utf-8"

Hi Mikko,

On Wed, Dec 23, 2026 at 09:09:54AM +0200, Mikko Rapeli wrote:
> Yes, please increase INITRAMFS_MAXSIZE and include wifi support.

Thanks for the review. v1 didn't make it to the list as I wasn't
subscribed yet. I've sent v2 which raises INITRAMFS_MAXSIZE and adds
the WiFi firmware:

https://lore.kernel.org/poky/20261223074044.387538-1-xinlon@qti.qualcomm.com/

Thanks,
Xinzheng
