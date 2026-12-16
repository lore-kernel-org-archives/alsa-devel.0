Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C5D606A686
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:06:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=cRgtSFEK;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O8nmFVQq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QwLrUtT+
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 8CC576027C;
	Wed, 16 Dec 2026 18:06:13 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 8CC576027C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797440784;
	bh=lImKaKmyBpR03NTbbiDGC6ZwkU3eQ34PXG548Oxy118=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=cRgtSFEKpZQ6vseiyZ7XSpl2CSJGeAta8wegTYQZapUB2MZY4WsBj4mWz5i6m7Rgp
	 3vf+/3tFwrwhAj37MIf5A0gaoSlKxaaph9FM9/IlIVqXmb5na3d57HP8FbRri3e7xZ
	 ItH5x/53ntH2xHt8wgXFhjqRCtdhcUXVdwFfg6C8=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A41A6F8970A; Wed, 16 Dec 2026 18:02:51 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 15F11F8079B;
	Wed, 16 Dec 2026 18:02:51 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 60201F804B2; Wed, 16 Dec 2026 09:03:54 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797408230;
	b=o3xfEjL+2+r/3SUTpv2y2kTvsin2bLoup1X/+1cx0bby+nA2j/Dx6U/wxJLh7PpfJVMM
	 z89QKVU0BaAASvprHUaPKiXfQACf0nKLOGYR8GAQ7+NCSnDqEbFNAJm5sKpb1G/4Esv2e
	 o5+IOsuphYZaRtS1SnMu/fPU7MPK+ZPqEQM9TbZV3p3OyCO4spXqczeKMWyKF1XLjlQAo
	 SKLNjyBJynU5X6FRSAQ2ewrpwHvCJylevFrIRzbf0ARWF7DIp6tqcq1OBdKNSN38Jn84x
	 x6VEn2+T9Bh9pgcFQpQV3xt1TD6PCG3EUvzmWXdgEtpsCOL3a+jj+77/Ec8mfyvZByQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797408230;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=lImKaKmyBpR03NTbbiDGC6ZwkU3eQ34PXG548Oxy118=;
	b=T80yVbdAapEPX7TP+YUsLOoCRTATz/oe981odHf71OnlrX56SKv/HeV2WKCM5J/vTNMJ
	 yttmcBNwxSU0noTHQDN/f8QEhkZKtugr1IiT6lxXfdbbT5I3LMwcx+shWTXoYn9Vs6Aq7
	 c9vQhuXm1T2vjES7grZJpD+mJ+r+t4jGsjQ131FWkFLYdPIxPu2C135gFs+B8BJsUgQK9
	 VMMYqfIVkYXTu+fYYhIRDpOkcAs6p+X6WaBBXvJBRz1BZgeFZF15NGiXoJn3+/oJbdFQu
	 u8xkRK2JumkLtelyv0qihDw51k5m98wdV6wR+unxzpl36NSyzlF6C7OVp4joy6cC6zg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=O8nmFVQq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=QwLrUtT+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id E1168F8047D
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 09:03:47 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz E1168F8047D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=O8nmFVQq;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=QwLrUtT+
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG7bKts1573657
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:03:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=cvoyFHCkQvO
	kxv7Ovg6VDr6iqQHbTOYk0QIrVD7JIh4=; b=O8nmFVQqQ9lcV2REZ8q1xmov+Ad
	MOu7zKs9se2D6Cx56QjuPmDYyGap/rhpIMd0btBXMdimRYLgtxSrJJFTcBqJk6T9
	yu9guIJfyx61k0Sdezt2e0+lWBj4crCJ5bsBsii5lydPrs9u5p4gRr+ncDXtB0IR
	eMDnIiXWPByz60EY+QHtSopCkGm2ugCScDnkDeHoE16OxaeOr40VSjWpsqwxWs4t
	Dfvd4ReP86pTDvadVw4o25WprHqshWRAb/FVj7T159AB3L+MbZ9jRMnALYa1flWn
	aghVBJ8U/h2paVCW1LXWG0sGVe4LhoRyyo4E5vpFfgmDP35bIVwhAwz4tNw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com
 [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8up7a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:03:45 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id
 ada2fe7eead31-7d65ae19133so1183870137.0
        for <alsa-devel@alsa-project.org>;
 Wed, 16 Dec 2026 00:03:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408225; x=1798013025;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cvoyFHCkQvOkxv7Ovg6VDr6iqQHbTOYk0QIrVD7JIh4=;
        b=QwLrUtT+D3Y0h8z0+dwLwNTVm5nnVr88dliNVRf6EB0MNNBnFJ0bd0JqhEFqrfrCS5
         YwpHNwBrf3Eq+3oIsVFe002zk4NrMPkVhldrcDiLmSBqTVBOa5E4JRCLvGSUH/cv4uWb
         ov1f8IDYvf5/Nn2V2FpM43cb9cfnKshgXY9ZC94hZOthB89Cj37igKD2icsmyCis6AHb
         XZB2PUXFyY+VGIoW6iwqYY7rh0zD6HIrx03dpUSF/r8pigYsHdi0J4DzNLpzI7zQtgf6
         PeigfQTsOpYGFGDyEn6yrwObVTz1v/NyMmbR5olNRCsXOVejG+7S3jNHYT68K4uIli6p
         9lXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408225; x=1798013025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cvoyFHCkQvOkxv7Ovg6VDr6iqQHbTOYk0QIrVD7JIh4=;
        b=NL+qEVp8d6fVI6w24ePYVh/sCjL0rY2NQDBS5MAdmNnJxNQWIs9OOWS8ttyCMpLUss
         eY4V6nOCNROrFqMOWHXI/Hw2JI/O+CyYPE/PJsnRK9FHDvEyxpyKzbFYgthOH6L7e6GO
         5z+f6Kp2BjDezpjggOCdAuD3ZJSYwlmbb9gWddUxa/g7zwTzA7e7g7K/w0YhifZExg7V
         6UpUBCuzUCvA+1Klk81BobA9r9d/mFRwjUIQQrww4ndKBSuP2ENi2fqTB+90BFDWbq+Y
         oLFlLd2+mGqX6H7x87ls3Lq4IsDexmwmCPrhOy3p/sle2kk5CuLvI6U+rZR1o80CctvU
         PUKw==
X-Forwarded-Encrypted: i=1;
 AL+hErFyktT/ZpAQoORhhFqmsis1woLCXrUy0VaUnnVoUoLxvnVN/tZ7ToKkbxQf8kkMukCP5iwU79Q50tiN@alsa-project.org
X-Gm-Message-State: AB4q+uFXUBZz8AE3zUqHzIEP/ufaZjjFnHQdTercPwB5OIARhGFHR9l2
	1j3nxGTjtIVPed5rch/V+fXgWOLldNHk6Yyn0ZPZ4x9Gz1EHSzHqDpe2HovxKqgOKCfoiW0j4t0
	IuoGJpqaSt4B74jBV7FVbE+f34k/tMqrv2fEdQYnZ+GrZIRlhDx5mjolywmopatwKMm2nzYIucA
	==
X-Gm-Gg: AZFdTZet4fUPW8R68HGuKUg5gt4qY2GsWdBgfG8VSqsCtQ28kB8I+ug31iWNAl2qiJ0
	Yph/xHpNdfS/pb6feHiky8qHBm5EX6j/Y7XRc2jefLQr1gK10OJAzLHWhZ/tTtwi12+OGtQ4Dso
	uMsxdmqgWP0/2TWshkt1Pj0E23O+65eXBYk7vl40XQv81ggOax9yONAGexN2uXtAkgMWLKKxDPd
	Xoi4apeWxTL4uIgFU7AUQ//R/yVGXczoatvLyFuCSkbVtv5cQjJ4FLlOyloHMYCJsPJyK9DEjb6
	TMigfNrN7oLAqzL/yxl45yM2EC2/GrqEMyYzLH+ZqkgTbl3ABSzFVnp5zPScAJt7VvmZ/CPJZ3F
	gekVNPURmMPmV/VZopcuQr5d2u/o/9dYMilYXlzyTrKQK+oDOsPh8WpDTz+S8ndyhSSxdxG0VfZ
	M=
X-Received: by 2002:a05:6102:549f:b0:7db:29e5:a6e5 with SMTP id
 ada2fe7eead31-7dbd03c32f5mr989098137.29.1797408225188;
        Wed, 16 Dec 2026 00:03:45 -0800 (PST)
X-Received: by 2002:a05:6102:549f:b0:7db:29e5:a6e5 with SMTP id
 ada2fe7eead31-7dbd03c32f5mr989092137.29.1797408224806;
        Wed, 16 Dec 2026 00:03:44 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:44 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 01/25] ASoC: soc-core: bump MAX_DEFAULT_CH_MAP_SIZE to 18
Date: Wed, 16 Dec 2026 08:02:59 +0000
Message-ID: <20261216080323.19893-2-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b2245e1 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=yC-0_ovQAAAA:8 a=t7f8eNB_dtoVRbBvnb4A:9 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-GUID: cEuOOy7prLOpWC00E7RMmRj8bjz4SKY_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX30PVBA483qC4
 cD80JPwCsdx30tn/dbqn097B8mS3cFrDKJi05icnoCqSJqCbqP63HiVO5G6kCfCnB57+kMziOsZ
 WiTr/4vFN0xXbV/4l0TXlB+nwzR1q/w=
X-Proofpoint-ORIG-GUID: cEuOOy7prLOpWC00E7RMmRj8bjz4SKY_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX3HHWWn9nOhOR
 nCgXbV21CqOtaF/mk+g4CBZkSEj+cfgEqOHDrHwQmketrNTXiG+7VxnlO1dwWsAi6fArBRitl4a
 ij45lqfSqKkaQbgN2rPDlfK4q/ceInr+lFYa3aVIQIuQ7euayvAt/XzWKAJk1uYjxmsLw+/a/wd
 SWTZSOuWunCX857TREIOPYkMkIr3BOhajiE50hWoHNUHZfRiz2j+xpQX0SPnwvatOmNUS0+cGIj
 JTvIOu0BfynaKgQJ9dyv4yA21fjAAwKaQ39fKpgSpsvUApkm2qCjn+1RmD8aysUEiSvX45UYLEt
 HTjfObhnAnf43z9TAFgcXUZzE71IfL5vPLO+AzxUYPN9ff7ccpTVmawfvHWyysxsNKAA4bfEmgq
 hmI5DzT05gvSEtGMRoPAPe4IuozsK/OSmBL4XJsWrqxUeADXsRd+fml6FGX28JLIwkjIYZkJgRp
 KCqHrgTS2xtpxN1lcwg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160031
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: REDUTMRPKUFPWGAPH4U6V4Q22W5G67ZA
X-Message-ID-Hash: REDUTMRPKUFPWGAPH4U6V4Q22W5G67ZA
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:02:17 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/REDUTMRPKUFPWGAPH4U6V4Q22W5G67ZA/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

The WSA Playback BE on glymur-crd carries 4 WSA speakers plus their V/I
sense feedback for speaker protection, which works out to 18 codec DAIs
on one link (4 speakers x 2 DAIs + 8 SoundWire ports + 2 WSA-macro
DAIs). The current 12-entry default ch_maps reject the link up front.

Grow the three default tables and the cap from 12 to 18.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Acked-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 sound/soc/soc-core.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index f9223f74b001..4456dad17cc0 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -766,7 +766,7 @@ static int soc_dai_link_sanity_check(struct snd_soc_card *card,
 	return -EINVAL;
 }
 
-#define MAX_DEFAULT_CH_MAP_SIZE 12
+#define MAX_DEFAULT_CH_MAP_SIZE 18
 static struct snd_soc_dai_link_ch_map default_ch_map_sync[MAX_DEFAULT_CH_MAP_SIZE] = {
 	{ .cpu = 0, .codec = 0 },
 	{ .cpu = 1, .codec = 1 },
@@ -780,6 +780,12 @@ static struct snd_soc_dai_link_ch_map default_ch_map_sync[MAX_DEFAULT_CH_MAP_SIZ
 	{ .cpu = 9, .codec = 9 },
 	{ .cpu = 10, .codec = 10 },
 	{ .cpu = 11, .codec = 11 },
+	{ .cpu = 12, .codec = 12 },
+	{ .cpu = 13, .codec = 13 },
+	{ .cpu = 14, .codec = 14 },
+	{ .cpu = 15, .codec = 15 },
+	{ .cpu = 16, .codec = 16 },
+	{ .cpu = 17, .codec = 17 },
 };
 static struct snd_soc_dai_link_ch_map default_ch_map_1cpu[MAX_DEFAULT_CH_MAP_SIZE] = {
 	{ .cpu = 0, .codec = 0 },
@@ -794,6 +800,12 @@ static struct snd_soc_dai_link_ch_map default_ch_map_1cpu[MAX_DEFAULT_CH_MAP_SIZ
 	{ .cpu = 0, .codec = 9 },
 	{ .cpu = 0, .codec = 10 },
 	{ .cpu = 0, .codec = 11 },
+	{ .cpu = 0, .codec = 12 },
+	{ .cpu = 0, .codec = 13 },
+	{ .cpu = 0, .codec = 14 },
+	{ .cpu = 0, .codec = 15 },
+	{ .cpu = 0, .codec = 16 },
+	{ .cpu = 0, .codec = 17 },
 };
 static struct snd_soc_dai_link_ch_map default_ch_map_1codec[MAX_DEFAULT_CH_MAP_SIZE] = {
 	{ .cpu = 0, .codec = 0 },
@@ -808,6 +820,12 @@ static struct snd_soc_dai_link_ch_map default_ch_map_1codec[MAX_DEFAULT_CH_MAP_S
 	{ .cpu = 9, .codec = 0 },
 	{ .cpu = 10, .codec = 0 },
 	{ .cpu = 11, .codec = 0 },
+	{ .cpu = 12, .codec = 0 },
+	{ .cpu = 13, .codec = 0 },
+	{ .cpu = 14, .codec = 0 },
+	{ .cpu = 15, .codec = 0 },
+	{ .cpu = 16, .codec = 0 },
+	{ .cpu = 17, .codec = 0 },
 };
 static int snd_soc_compensate_channel_connection_map(struct snd_soc_card *card,
 						     struct snd_soc_dai_link *dai_link)
-- 
2.53.0

