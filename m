Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D20E0606A322
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=BiLldri3;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YIfvNx4l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z6VWknyN
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 39440602A4;
	Wed,  2 Dec 2026 11:33:32 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 39440602A4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796207622;
	bh=ji0L30CTp3wlSZGmhldAS9hg86S8nBcNSEb5+vGt7Hw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=BiLldri3BvyiC10p7a1m52gCglQsXrdw6CSRSLWIVFYd/LG44I8PLwihc2K87arMd
	 Chk3KhiAsaOGRKS0TP1QdThfDnjzcBlmkaHIHhV+J/PPc6yHeXERLpK4jDOpjndmbA
	 dbRLBgJfsQRnddcsFBSeJtS2/vTj//VudRl+C6zY=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 65035F8061C; Wed,  2 Dec 2026 11:31:35 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id EFB8DF8070B;
	Wed,  2 Dec 2026 11:31:34 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 15249F80527; Thu, 26 Nov 2026 19:38:27 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1795718306;
	b=flraiK7jUXDG8nch3KoQ129X92gXzDw9hIKb8CZq+9Wygq60jvPt8zehuRn4M1PbGKGa
	 7xMOaOxFSvqCE/6yiv4Q3K5XT1HnmXEd8xnX+Vj8Lr5QHfpqWMXn/i9fZGm536uoqX804
	 +QcZwDeSMxbjcObJrG0Lujgy9nIb5qECL5Q+UnrXmhPx+n4zwe+P52O6I77hROBuI0F0f
	 WDx5U5tWDVnL1PNYdf0OuPdfXWv/yEoVf70O1EkFJ6DPJ4WbZgqeHJRGMTp6O0d+qzewG
	 HYtOhamikcDhjAAx9vGTFkvfXgr60tMQLBD9W99iqFfrufXcRZ9mZ30MwxaJEDCtrxA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1795718306;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=ji0L30CTp3wlSZGmhldAS9hg86S8nBcNSEb5+vGt7Hw=;
	b=QUwGpREiYQxJhevGD8TU6U+nqj2xp8y6Bf/gJzo/aTJPQzoqbYqLNNpny7Y9H2kV/lRa
	 8a4QZZTYAXh5evDpjoJxTlslyZiM5G+v4EuPEGzmbKZPfVuDY5bufZOjtdAxDUd01b2i9
	 XLcQugBrTdh4JgSN1FyxndsznyTcMhJChkPAdFDuTa3w16avUm9jtUzJyVr462BGMESjI
	 SNUlId0ptv4PHceInGmgzWwu4uDQVYiCGEX0M46YURMxexzSL4OlUXCWz4hAmhzNNQFDM
	 R+NG1CaSVMhvYvKQg8VIqrz6ibhh2rIXzOqwGNAfH6HdEFxxIUQDkK1a0iGijBLyprw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=YIfvNx4l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Z6VWknyN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 1EDB7F800AE
	for <alsa-devel@alsa-project.org>; Thu, 26 Nov 2026 19:38:24 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 1EDB7F800AE
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=YIfvNx4l;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Z6VWknyN
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AQFuDDZ3357327
	for <alsa-devel@alsa-project.org>; Thu, 26 Nov 2026 18:38:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=5RyW/8S38on
	4s8FH5B3EhnUMU8XwOhqAS4tkeTqtcdo=; b=YIfvNx4lK+UuMsi6wyjFGRiOB9c
	Pulv5JqoLlJ1zdHkPG0hZ4MpQbNptT/GJPb/P35rZBvgocFZ7qLLr7A56wvy+6M0
	gvC0IF4GO/rDwAlXpJYBU5y8EYFbq5mtJw5zRMVNVIoRzjEGTKGMiYARCK8T1QdL
	I6fVrGK3WmHOusN2FFeCvpQoc2KeA2uSNhKljZSuSCCGLuXieldYF9z9gG11gDJ8
	Zo4WGdmLHXD2K67GUbno2PDHhc7/ML+kGzJTxCD3qAdCdW/alzz4WL9uQ8xWhtPx
	PvUz7Z0SizPuW8ntVHePgj+773qC2T+wufQL/W8pfV69SjQ6z+T+yqaTJww==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j66qfc4vd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Thu, 26 Nov 2026 18:38:22 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-934963b2bc0so1273523985a.3
        for <alsa-devel@alsa-project.org>;
 Thu, 26 Nov 2026 10:38:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795718302; x=1796323102;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5RyW/8S38on4s8FH5B3EhnUMU8XwOhqAS4tkeTqtcdo=;
        b=Z6VWknyNavjzfAOohdNyOQoio8mU+c8gf65moQ/biRag2QTo4sxCp/3VxaBKcPj6W/
         Ez7HrS1WVMFeXeyYEQl5Ov6S/M5AKENfkWRJA9aj3tYdnwS9ZxToZHYk/PznL3Ou5oRf
         J7eR0wao0Sa3oFzY2UbwNAxhBm0W1ut7S+tcv/Fq5cWXbudNCnAKB3jwg/x0mWZyKhhT
         LRs6Fm5iZ/YlD9QcAgSPv+52HS7uf9tjGKBo7pqlnOWaTshz7BvXKEqrk9/2xpS/cPzW
         TMtjPTowBJpLN/6LdIwQQ6Cl9tvrT7jeXTjiKcbgg1WSUS4Q0jxiHljXr3pWdS1gezCr
         fRMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795718302; x=1796323102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5RyW/8S38on4s8FH5B3EhnUMU8XwOhqAS4tkeTqtcdo=;
        b=nx0PXQP8li+CpeugtjH2Y7u2KLfpCmvI/2K4qjy9Fc8yPBoZpNqMYuPXQA9Le5ubuA
         vGayIWqOLx0lVgDM5itBXOSuRtE1kw12ddDmlOCO5tQH4vLJKVPdmIVIuqqP9rCeHntP
         vo8J2Hd7btUuObeXcVuZsK6UdgUd/Dfd4hxTlgAsGdMZxKH9Rer7ybrY0zl/DCH+NLg8
         owhcUwGpCA7XFW1RxQX18KFezWn71OBcbtItGv9BRJ2jHte30lkXdZdnU3x2fqNmWHww
         EmMXlASTIRGyYjF+zowOV/3Ko2UuR8RlnV4u6GBIpeuLCLXGAIB8hXCliR8wH1fygrE4
         TAFw==
X-Forwarded-Encrypted: i=1;
 AL+hErGzD9+KUB9hgIYcqE6Dsvmi1QFFwOTJjHwb4h3ztmAZLUECZzQn2EeNCQyhb3fcnxB4JnsQs9lrQX4W@alsa-project.org
X-Gm-Message-State: APuU4Z/wTa6Pg9uKDhEKBWGYIrT1oonEHrq+OwAO94ihZpzLOMT2iilF
	GyVTKthfRFzXMKdjEjZheHfqqueSGDXwqdfRQVrP8HfjhMPo5RWRm7u+jrs88jryDag9M/2zw45
	W9WIFikfmkWFFgJBKexYgAo2pgtrSXwVP0jtflF/35h8ynXmVXMx7jPwJeQcp8ucJUg==
X-Gm-Gg: AZFdTZdkK2PXh7TPObQHBCBCq6vnamdFV9ZINaAphe3bU5gjR2IdF66dOUVk7speEo0
	1MX/pfAfC7it51kdHuNEkK8RvN5Yq+qhQUR9w86Fc2Ipg/SPq2hIP3cB6/nQ/cyI6TcXtPUmeG/
	YCCuaABnMm+wxy1uEg0Z5YJjUS/AHek3t18AF7TwCO1hYxTAdoPOy8O27hEpZ/g8OHWzijRljE9
	58JeFGDVkUx5rmeWOwTHcYrqWO2UJ2Qd3iuxTpM/e6849DIzsM41gBevl2VsZMnb6V/rG4hEp7b
	/xGuqED+WGyCWoyCJA3q85iiG8l2PI42q4PhFOeqa5mSM0Lc7Us/PuyhP61nlaaUKP9MWhSt6he
	cKV55yyNq1ccMElRtXPlcb2/bvuj6V4Qm7GnA26V0w2zMjZznEmMM77Fef4m0Xkrm
X-Received: by 2002:a05:620a:1713:b0:93c:6534:d04d with SMTP id
 af79cd13be357-949baa0d7admr3927437485a.35.1795718302026;
        Thu, 26 Nov 2026 10:38:22 -0800 (PST)
X-Received: by 2002:a05:620a:1713:b0:93c:6534:d04d with SMTP id
 af79cd13be357-949baa0d7admr3927432285a.35.1795718301512;
        Thu, 26 Nov 2026 10:38:21 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb895f7bc1sm239659035e9.3.2026.11.26.10.38.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 26 Nov 2026 10:38:20 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: andersson@kernel.org, konrad.dybcio@oss.qualcomm.com,
 abel.vesa@linaro.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH 2/7] arm64: dts: qcom: glymur-crd: enable WCD9378 headset
 codec
Date: Thu, 26 Nov 2026 18:38:01 +0000
Message-ID: <20261126183806.172485-3-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: bgVoRvRtsB4E2PvlFVTWiffwA4c0sT3b
X-Proofpoint-GUID: bgVoRvRtsB4E2PvlFVTWiffwA4c0sT3b
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI2MDA3MyBTYWx0ZWRfX0jsbB4DtgEo5
 +xs4a0jtZFHh6Nz0OXjUsJepcVGiBNOM2HmBQnMjWEGtt2p6F0XUlK45SC42BhVdpAUdpdwYoaP
 2SpSxbYeo5V661yusKUNZbPGw77SPbc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI2MDA3MyBTYWx0ZWRfXxZrPxS5RjsuQ
 /7MSK63X4RsIvd4dYw76NvHHn693AAKM40pPEYJ2MnrY8IzRJXXNRZIY0bZ5TEM7jTDgw2gS81u
 gZHZLaHwqdVK12YhG7Z9A7EYc6AXfrgO1nRFGsMFsbpsQ6S6ilqc4w2+aJndnYu9Ml0/FXOa3ux
 IKuN1kukfy23bevsPJThg4QESQqV7IUPZdpFembhCgU8CSjTaKDcrjIqjkxHncvno+2ES91S4qU
 pYq0wYFBOS8SbrIB3FxnUm1iLPrCuPH/Q94/n4MwTPX21xpj0fMW9jL6BOEjUZq9OoKqaN+fIsT
 fBvKMZSqcWUxAXql7GUB7WiRJfPzLR4jryxS1OG0GSbo7gHzXMn35+54xzHi9o3SbWKmNW5Gyy0
 ZBIDyRBgzRK3znKVMUaFTU4HeuArv29uRLWmd8C/kLGZjUFm6p43KQzJ6no72/2q4JQXBvHXyGV
 dG3Zk0R50pBQBmpmdWQ==
X-Authority-Analysis: v=2.4 cv=Q5VHcI2a c=1 sm=1 tr=0 ts=6b087c9e cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=imSGFiSTgn8yRhLT7isA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-26_04,2026-11-26_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 bulkscore=0
 priorityscore=1501 suspectscore=0 malwarescore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611260073
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: HJ2TCZ6OJZR5TORRWYY77Z5FH6PQRH3O
X-Message-ID-Hash: HJ2TCZ6OJZR5TORRWYY77Z5FH6PQRH3O
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:30:46 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/HJ2TCZ6OJZR5TORRWYY77Z5FH6PQRH3O/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Enable the WCD9378 SDCA-compliant headset codec on SoundWire.  swr2
is the SDCA primary and swr1 is a DATA-only multi-master dependent
(lanes 2/3); the WCD Playback and WCD Capture DAI links run through
the LPASS RX/TX macros.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 83 +++++++++++++++++++++++-
 1 file changed, 82 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index 3a9cd5f3ec2b..be0a2cf10f54 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -242,7 +242,10 @@ sound {
 				"VA DMIC2", "vdd-micb",
 				"VA DMIC3", "vdd-micb",
 				"VA DMIC4", "vdd-micb",
-				"VA DMIC5", "vdd-micb";
+				"VA DMIC5", "vdd-micb",
+				"IT 41 Playback", "HPHL_OUT",
+				"IT 41 Playback", "HPHR_OUT",
+				"TX SWR_INPUT1", "OT 36 Capture";
 
 		wsa-dai-link {
 			link-name = "WSA Playback";
@@ -263,6 +266,38 @@ platform {
 			};
 		};
 
+		wcd-playback-dai-link {
+			link-name = "WCD Playback";
+
+			cpu {
+				sound-dai = <&q6apmbedai RX_CODEC_DMA_RX_0>;
+			};
+
+			codec {
+				sound-dai = <&wcd9378c 0>, <&swr2 0>, <&lpass_rxmacro 0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		wcd-capture-dai-link {
+			link-name = "WCD Capture";
+
+			cpu {
+				sound-dai = <&q6apmbedai TX_CODEC_DMA_TX_3>;
+			};
+
+			codec {
+				sound-dai = <&wcd9378c 18>, <&swr2 1>, <&lpass_txmacro 0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
 		va-dai-link {
 			link-name = "VA Capture";
 
@@ -791,6 +826,44 @@ right_tweeter: speaker@0,1 {
 	};
 };
 
+/* WCD9378 multi-master: swr2 primary + swr1 dependent (DATA lanes 2/3). */
+&swr1 {
+	qcom,multi-master-mode = "dependent";
+	qcom,multi-master-peer = <&swr2 0>;
+	num-lanes = <2>;
+
+	status = "okay";
+};
+
+&swr2 {
+	qcom,multi-master-mode = "primary";
+	qcom,multi-master-peer = <&swr1 5>;
+	num-lanes = <2>;
+
+	status = "okay";
+
+	wcd9378c: codec@3,0 {
+		compatible = "sdw20217011000";
+		reg = <0 3>;
+
+		pinctrl-names = "default";
+		pinctrl-0 = <&wcd_default>;
+
+		qcom,sdca-compliant;
+
+		qcom,port-mapping = <2 2 3 4 5 6 7 8>;
+
+		reset-gpios = <&tlmm 191 GPIO_ACTIVE_LOW>;
+
+		vdd-buck-supply = <&vreg_l15b0>;
+		vdd-rxtx-supply = <&vreg_l15b0>;
+		vdd-io-supply = <&vreg_l18b0>;
+		vdd-mic-bias-supply = <&vreg_bob1_e0>;
+
+		#sound-dai-cells = <1>;
+	};
+};
+
 &remoteproc_soccp {
 	firmware-name = "qcom/glymur/soccp.mbn",
 			"qcom/glymur/soccp_dtb.mbn";
@@ -961,6 +1034,14 @@ wcn_wlan_bt_en: wcn-wlan-bt-en-state {
 		bias-disable;
 	};
 
+	wcd_default: wcd-reset-n-active-state {
+		pins = "gpio191";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+		output-low;
+	};
+
 	wcn_sw_en: wcn-sw-en-state {
 		pins = "gpio94";
 		function = "gpio";
-- 
2.53.0

