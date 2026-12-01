Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 377F1606A322
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=DewQoM5H;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K//I/jmt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=exQgM4Xh
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id B272460624;
	Wed,  2 Dec 2026 11:56:28 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz B272460624
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208998;
	bh=zLxIbEe9jjPd8rToJX0KzjlGIoa1Zp7vt1ukvDwCMws=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=DewQoM5HCTGN5O/fpKW2z+FNCH1/nBUZ7DmdkB/7B5He9i9U7VepfpcvzaUgH3k6M
	 t/cF2AsODRnmC2SBZjPCnb01MBkvIUbJbK/yuOwDvs/1G4Ekcnivo+c8Rd7NnfCpUM
	 Ec1uA2X5DvUgltLW7HpQfD1979ukrRLpNZoYVKRU=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id B190FF89CED; Wed,  2 Dec 2026 11:39:46 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 1573BF89CEE;
	Wed,  2 Dec 2026 11:39:46 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 15BC0F805C8; Tue,  1 Dec 2026 13:48:20 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796129298;
	b=G01FflrMRaR7mjcapwnEn+WNskK3yeTnWFCZZeN6T7K7fR/bfVHs10Gz3AhA57CJYWzi
	 iGajrH2UZLsjtrXqLl5l/6bgabAZqXwvuzJF944+LNilNo8Mbf1p+Lys7YWMXK/+a65Cg
	 Sm3rW7/BieG20E4ZhOZfdbFSudWlwYnjunVKaLM4E0GXzOkqVlCmWfDCtfd7d9aY0MEMv
	 D6+zxl6ku+ANqxUM24OfN+d5XKzcbRIl2CB0rl9GhPAdLtc2pHj2N+A+kOyl5d/OslRPy
	 optdlSLPhXm8F9Ij0PHiNyjX2KryZARYHGCkthuuyoqEnMfL5kDaSirZT8zE81Pi6yw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796129298;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=zLxIbEe9jjPd8rToJX0KzjlGIoa1Zp7vt1ukvDwCMws=;
	b=EV73DSKD2MgEMQOyo5oYyGP0Au+bH82FbZjp1E/JCbRfZftHELWkfp1zNLoRK6wV+WR+
	 JelWuOemQDUAUkpZZBebm39rya/QvvQP707G27y0RhYoCshNiaopJWIELBOJaRJ1p3Dgw
	 IilyRz/vYreqJPEnDNsLtvohYe9niUGxjJfsUrNah5S5MZ3o/Q9kNQDd+lQIENnDVREAX
	 dj49IJrnFWWzKR3SDT4shJ14c+mtdx+wOeIayYu2drnKb6Y7Lbd9WuWXqZ6/hQn+QMbaT
	 ZKulEYzG9hK0ljOIu7vtBmMFgoJVFP1wQk00VLfpHBszEJt7ZVLO4AoS6PkSivPqR+w==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b="K//I/jmt";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=exQgM4Xh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id B8E03F8053D
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 13:48:16 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz B8E03F8053D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=K//I/jmt;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=exQgM4Xh
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1AQALm1722817
	for <alsa-devel@alsa-project.org>; Tue, 1 Dec 2026 12:48:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=sdHfAwVsSM3
	RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=; b=K//I/jmt3jMYAw18dARgdB/xaXB
	Nxc1Q1Gq9AyM1yFaIQS9lZH4HRKuqTP22iDI/ORiMTxN+forwlubGv3nwQAtsJc/
	DxC/AiGoUyERJJsAVjYrIM46E9CRLrJ19InAzATPWl/1lJlH8UviB1+r+0b+pcKc
	4FQJfkTbuu3m6sqDMSBEd/+OwxAnwfTWZVbH6yJwXMr/plpGA2s52XwqKmSg7FwA
	vBcDa3pf7F8Ju10fBaSvWSgnH+UzLbLIrqrII3kGC5Vt3ag6AhhTzk9e1V/g2MKb
	hEmXMp9LIjKkni7XVmNWgHAuLA5NmvKT8PrXe+9J5PPlDbkQ0IUEiT6zgMg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadhfn6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Tue, 01 Dec 2026 12:48:14 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-947a607ec40so1200604085a.3
        for <alsa-devel@alsa-project.org>;
 Tue, 01 Dec 2026 04:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129294; x=1796734094;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=exQgM4XhiGxqytqx6hGw80CaA4NGIiTzUrHVQ96peBiD923IxxTxTohN7fjo6elDTE
         2em9SM4uhjLgJA+3IsQit9nguwh5Ia81hEoBLSLioZG1EAplXct1UdPR1dGPTyw509BI
         G60mlUKOrSAc9r3n5H234YqRwDvTMU05HqRK4LoqVa/IWakgSFvKLk2U39HDRTcELLBR
         MXRHMoGGOzhGIN9zcQaJwMpB6HLilErX0VylKBHQaICIlSXwh7pOMyTglPWRqINzMtqH
         JNEs34bUB8Md/7y3Mm7KOwFdzc1tj8O6Q8XdrjuCkHjTtz98OsYAgNf5i8ea3sVynITJ
         NywA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129294; x=1796734094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=nbQN8dJSJx4C+/+j+tzhAZUNB+zZiQlIYkoxCSLJTfhbCZJ9147B9dcW7V3YhaMIHf
         7Xu/S/4q9A9OuPbxWqACaTRdNKgR5cOUqOZwnu6wcdWp2ii3QIn4ClW8pOv7xqDOOsMQ
         GZP9GKmpCxFm/JCTM6Zi7rQbmlXMnF6JG7KULUI36MZANyPPCuRnhToD9Yjz7h3gtaM/
         KqnLrMvRt4q6VGxuzzB6lYlDO50UN967JpvAyw7atksEOPrPZfwbacjKshtBdkj1soh0
         2mQ3VjbVS5pvNpHsoAdj4rPzMbnpGPcw2YqT6rAG/laTeQNPbMbAXCnyroObkGkTOcA8
         Ic1A==
X-Forwarded-Encrypted: i=1;
 AL+hErFYvBE/LRrEEXD7hrKdDxTvkCslLaFBSvKnJSk50vIgIJyRrU6tPKiv6SJg7UteUXDYbMOh+L0UCsbt@alsa-project.org
X-Gm-Message-State: APuU4Z8MbvTMXCFJh+7HJRq1BFBLtCSZp0qRcxcQG7e9OO8QNGOg7zrg
	TUy1uGE70Il36ZrdTmAnQTguOF2bHkJt2iF+tmYpD5Ri1QO0AOqkCxk1Gvd95sj7GC/W9GK69ht
	Sddq/gpOSgflnVM23BdzokRqNOC0yu38c4xEdxpKUajZqv9IfbMaPRnGUQsaZetKGug==
X-Gm-Gg: AZFdTZemuYtsSZciC2IhwlHarv3bWR2sx53pg9AcflBbi/p77WVtEDo4WsXTcSegoiJ
	cp6KilvLz9vbBScM2njXqp0xlHjOnMZwJ1KfrCNYd7bpI87sd/3efKouE1OBCajsbke1UVF/93k
	WGO0u3fFF4m3Fqe35QP6xM2v8Sq5CE8PZB6wurQ7jPzFN8a7nYGxsHGKp5ZkJSea9fsiauGllcq
	fKNlCDBjYa97pF78Yw5w7ID4E+jXMP4lQ6IcA2GjnqqdOF8XRV99qr6bujq31ROz7+F0OoaVejw
	obnQ3cNU3OJNDmRBp3ySbpmre/Ck60fFl0NDV012OdT4PyqK3BuKZUkRosNJp2g7OkkeKNOWGyR
	OIDAC0HrpNjfaHi+W8OIG06OoMz3tEi7jdc3eWOaYRnPkQ1PR7U3d9N2mNHyPesZA
X-Received: by 2002:a05:620a:40cd:b0:949:5c62:e775 with SMTP id
 af79cd13be357-949ba9b991fmr7129439285a.15.1796129293605;
        Tue, 01 Dec 2026 04:48:13 -0800 (PST)
X-Received: by 2002:a05:620a:40cd:b0:949:5c62:e775 with SMTP id
 af79cd13be357-949ba9b991fmr7129432285a.15.1796129293097;
        Tue, 01 Dec 2026 04:48:13 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:12 -0800 (PST)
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
        Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org,
 Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v4 05/24] ASoC: dt-bindings: qcom,wsa8840: allow one sound DAI
 cell
Date: Tue,  1 Dec 2026 12:47:34 +0000
Message-ID: <20261201124753.196748-6-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 4oCDSieCWny93-rxwmLoAm9FLQzHmpIH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXwV5z1dHGyWLg
 oPVSG+QL9lZODyT+kNheDP+LaYjxPHiXpEaAMLUEs8nBIwL7/yfUOyIU3o65mWpYq6/HTOx2ZMe
 KAuTLNUPRjUCJqujBokvVoweUHA/kPLQn0iTciHiiN04c/Fy9Kp5KJM6xXpGdtYtqHxGovLTDxL
 gBQN/q/NXQx2+MF2DLkMbg5uU0HGbhBGbOKyxBsrSKaAatyUCoDECKBXCqeTMaWc5gm3C6+6am2
 CC7wZXW56XOebn30RaF/ssCxcjrbyGE0qa2vUquNIH954ZXH03oSNpZRoNfAb7ivnZ0ziHNkDZc
 DFUnxMjJQS6yxirMZjb6944aNvd2pRAo/AalDPHfZ0FG8dRk6qhRv7VTNs4cSaoubkMac9D6VSS
 3EuRCAkdU8eF769H3vWRV142R0XFLccFPW4kWPPcGhAimDaX+H1rLWHkrQOGsP9tr8oHRXSWwm5
 ZSpzQN+m1leuH0F1sAQ==
X-Proofpoint-ORIG-GUID: 4oCDSieCWny93-rxwmLoAm9FLQzHmpIH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX2M9kwSe7JZJp
 yOWZC1SRgnEKQZelHyvyZYgU1GwEt+cn/ReM/Q2CUoMoUttq8ko95pj7S/atakAQ8cDoGJ9yORh
 egQlaVHXEP0HybMWWd//x2gcPb11QWo=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ec20e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=kSI3p4Jxhxt2vPjtXf4A:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: SXB6FRJRQEOPP737NV5KTO5LKUTU7JIU
X-Message-ID-Hash: SXB6FRJRQEOPP737NV5KTO5LKUTU7JIU
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:36:09 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/SXB6FRJRQEOPP737NV5KTO5LKUTU7JIU/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The codec now has a VI sense capture DAI next to the playback DAI, so
boards which wire up speaker protection need to address them separately.
Allow '#sound-dai-cells' to be 1 for those, keeping 0 valid for the
boards which only use playback.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
index 866c5e780fb0..42ae6d60a874 100644
--- a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
@@ -41,7 +41,10 @@ properties:
     maxItems: 6
 
   '#sound-dai-cells':
-    const: 0
+    enum: [0, 1]
+    description:
+      Must be 1 on boards which use the VI sense capture DAI, so that the
+      playback and capture DAIs can be addressed separately.
 
   vdd-1p8-supply: true
   vdd-io-supply: true
-- 
2.53.0

