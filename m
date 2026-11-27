Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A91F606A334
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=p+sWJFCN;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DLFbTXj4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HW/2KvI8
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 0859360390;
	Wed,  2 Dec 2026 11:36:23 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 0859360390
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796207793;
	bh=3ynzrEENVXo5xpE64cmSjhtSemvXFHW8p6hqKnLL0zk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=p+sWJFCNfT2lhT6dwrKEdR1MR7Mk+ZDclLhlyBxMwbFGPJ6SRUGQtzjeMzfSiiLPA
	 Q6pS4FtTHqoFm18K7Jw7+FZh7To7alK5ITjHeH6PRMZ8mU5q0elLuW4H5p6AV9cxTi
	 rHPlKoUhlPr0jrZrcCTFX+parundI8H3EwbNoLSU=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1D63BF89636; Wed,  2 Dec 2026 11:32:34 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id C76B2F8962F;
	Wed,  2 Dec 2026 11:32:33 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 7F311F805EE; Fri, 27 Nov 2026 16:55:46 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1795794940;
	b=FICQd0JaIHXCzU0AATrF/xou2CSJxhEy64pePBRAVviZUFa6gE8i7qh/Y9kp4MDGk5TX
	 zMPfSHyo8DbAmOX7lFqWN6OUPcfT232AyDtfrnl2IxM9kQ7Y/8Go/7bP116f3/PtAKTc/
	 77hbXQsys34SEbHfIiQOv8qODhq9MIw7YXDJMiWlGESBCA5X13qMz/32UfA8BOHsJQSIF
	 UJ8dHgkI/a8GXrvUFzuSm92mvx8bS/NcvS2iVofAb1rLwLkLVTQfZesi0G7cUCx/WM2ak
	 EX/uH+GNNe9diZ2xlyvWiiFijdX9C0mlu1I1cmu66nJd0eQTTizljVIPxXadkiYehJA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1795794940;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=3ynzrEENVXo5xpE64cmSjhtSemvXFHW8p6hqKnLL0zk=;
	b=MIhojfc6d0DMc05o4+YXL/jISKemFuZzoCPj5vjBMyo6muheGIzawQcn6/EyPwGS3GqA
	 wh/J8pR9Vkc1Sn8xynw34DQH6bdnYSMlq4HGzYfQ2oTOeRMZq1fwxGi7q86BmWpQu7pAs
	 XeUfuLG0T22TK492MHAZKDCXx2tb7ZlEiCiVPEN1LmfOhYELAScaJgBJ8Sxp+t6G6/F4s
	 XSs3sBZ2eZqW2mG+somwiYIhKV1vMqWw40zwBILeribSFF7ZMgBR9wNrYscl05/ECHXAg
	 pd8tdZk+JSq/BTX0oB4zGOMs0xmbD31BF0+1dZ/IQkZgBQAB+tMjZz15NFsBdtUb7/g==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=DLFbTXj4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b="HW/2KvI8";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id A7026F8057A
	for <alsa-devel@alsa-project.org>; Fri, 27 Nov 2026 16:55:38 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz A7026F8057A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=DLFbTXj4;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=HW/2KvI8
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6ARFp3Q2706424
	for <alsa-devel@alsa-project.org>; Fri, 27 Nov 2026 15:55:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=dZvmTbygxl/
	XClFljr1KmcHrdVRr51qfi7CDWubHxqs=; b=DLFbTXj48d+iUKP8MXY1V6LJ7c/
	B5zTgkap38t4G7/IkaS+Fldgw5YmxoZmneh7zmU4HfNM8AE7505B30YK7VnhhOw0
	3yqNCnsZsk5q4siT3zmYCLcCMgwE+oWmCH2oTcqnv7kNU1yt16kHW4TpVwYgRIMd
	0Ul6xNnNYzcJ08o1lQ5Dh/dUMpAPSZxACipq4YFPoDREcQkSRyi/xSBmaQqJ0Zyv
	t/KfREBLp/hbEjM2DThaK1kdV6ZZ+rOILuZlPGD8QouRVSXvSBDvCcvqLAwUsVUf
	NogBmCWdfTqGdQUORppRp96UHkSLvoByQjRi9xvgx833jR/SoaVYonS+TYw==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j74g6t4uk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 27 Nov 2026 15:55:37 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-9213c7a506fso87418036d6.1
        for <alsa-devel@alsa-project.org>;
 Fri, 27 Nov 2026 07:55:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795794937; x=1796399737;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dZvmTbygxl/XClFljr1KmcHrdVRr51qfi7CDWubHxqs=;
        b=HW/2KvI8O8wrmoq3rAUEG0+KI1zobVBTXz+aAHbmUZIbvmyEFsVAg6rYNTF5WD8Edv
         rkQjWxBdUHKn/8uqNVzjakK8hgWsyEvvbiGpSauVS87yWyRYWWOM3kEAJ7k6JWimh5jS
         HWLYvlldTVZOvynenwcTZgiKGNt4+Ls/IlI/nKzhZn84f9HoTVkF/BtIvpac0pkzq1oG
         aWhRhYyRCAcYEyhJA83MyrtxQ1wkV+ezIM4SJFB6jA/vvxt5Y8vodBLJZOXSoDYeDdah
         rKtw8xcJL3JLf+kbx0MlULSokZax775dZlBSOVXwyDgyAgaDbqHqAVT2Ii5I5xZFoo3U
         rFKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795794937; x=1796399737;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dZvmTbygxl/XClFljr1KmcHrdVRr51qfi7CDWubHxqs=;
        b=JF6EuCTE1euwa59wYpFb3NKu7Biz1XeaaJUKCBGZIGQ/bczOLtAjQDEPlU6f5F9OaX
         P0HCPe7fCSHJNzMDGqaxshks+8jUKEBG/F1OoanV1ZLebNLjEpTF+jULVpl7Kq3Sqk9+
         xqyM/krHP4wMxQytDuZHYNRYJmBnq2AkxkkYwCXJ0mSVQ8em30w2QjzaECXGz63PArN0
         raYTC8qjPjIdcHS1E5zqJLZ47BdFgvsuW1+YKTXfCn2V/4rYzahGo6BEugJzONq7+TuJ
         arc/MQeZAOu/eZ6x+7iIGY7Z9pp2mHPUuc/stmxECbewV+oTTqA1LtSfGpyJVRp67mf8
         6SPA==
X-Forwarded-Encrypted: i=1;
 AL+hErG9yvOcgxgSWrdba/YZbIlSZlQs32dCmnAHYEPjtZqLtqr8Fh791PfY9bpxntPdJtE7IwXAPFQ1XdCP@alsa-project.org
X-Gm-Message-State: APuU4Z+PZzFlDMdf8nJuDu0VoLLkWLcCnaQJ37W2WoKpy0fuYqQ+CHOU
	JAflOgM1jwKSXKsSb4vCqOhkOJBJP/wcppAIl3Dmj5x2jKHOLXOAVsOIw2uyDuYnpEhCEqAzIcW
	27p4+4HlBjJgccJGCXoX3oHdv0glHIkQMzu1AaRdgtqnsntAXconJHJapOIp89XzAAw==
X-Gm-Gg: AZFdTZdPUJUpKlBPxRaucQ+0VFx04bZ+loHTWz4kYqF8R2Wr6LeXoXqD24mqXtHnkk1
	QcaQoZ/0pRH207CVifkVVGQJ5WZhTnssr0SFkCXruMmxtyK4TWpaSOHgk7yzDHckEhqQv/hvc5L
	UpUTXsDyXyyiRllnZuhykN2EfII08z5hH4dI4Ye3WWn7/HhvL1eycw1ijMBbBJZM4V4bpBCd4R0
	APP0O1X7NImL3Jln96ZyWorw9mnw+I1cDvNJH51yshXBhFSAvTOlXLD1Nr+/PE9D0gJ4Fzgfv1l
	wC9Ram4ET38MS1dC4FgkvLCkZfMCws7guafwYFAca35lEIuHdcSimn8EetEkhOoW4sHUUXEDn0R
	0UF1iZJ/cS4qZBJCq3sIX8weeEeCnnv4gC46wORvOhtfC8UvNv5kRXGS1Bzba4cIj
X-Received: by 2002:a05:620a:468e:b0:949:6027:7580 with SMTP id
 af79cd13be357-949bab7df00mr4612601885a.83.1795794936899;
        Fri, 27 Nov 2026 07:55:36 -0800 (PST)
X-Received: by 2002:a05:620a:468e:b0:949:6027:7580 with SMTP id
 af79cd13be357-949bab7df00mr4612595985a.83.1795794936461;
        Fri, 27 Nov 2026 07:55:36 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf6804sm47272636f8f.10.2026.11.27.07.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 27 Nov 2026 07:55:35 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: andersson@kernel.org, konrad.dybcio@oss.qualcomm.com,
 abel.vesa@linaro.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v2 2/7] arm64: dts: qcom: glymur-crd: enable WCD9378 headset
 codec
Date: Fri, 27 Nov 2026 15:55:15 +0000
Message-ID: <20261127155520.358909-3-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127155520.358909-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261127155520.358909-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: mpvmiGkbXbcUucAUUawB_dyftGDrlkoN
X-Authority-Analysis: v=2.4 cv=U5kHnuru c=1 sm=1 tr=0 ts=6b09a7f9 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=imSGFiSTgn8yRhLT7isA:9 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI3MDA2MyBTYWx0ZWRfX69g35m61cNId
 3RNqg7GM1slXm/hFojNayyjFNebIrUBIPILswngJJX0vBuXOMQsYo4R9nqphwRcVQJLOAmwoGh/
 N+i+69Scnln5CMTBQoUM8itSs5NZVZE=
X-Proofpoint-GUID: mpvmiGkbXbcUucAUUawB_dyftGDrlkoN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI3MDA2MyBTYWx0ZWRfX0PSXJCl6JzQH
 sfT+ahYOvroZSQmEfkxidseUdaphh0f/URAukozEXbizWwOTEvd2/CtEvBnYKJIvYop76sI0k3y
 WCW5DThx0vUBU6D9onqaSfBc9GZOI0x5umd1xHo1jN2FLXvkKbQYySEYDbV9Iegb5d+IjeQakpI
 4bq1UOkh+aFOUtxHL4CtzhT9U0IYGu6+e5P408mYzXRNXtCK1xVf/E4PmEyZJx/KJWq2C99NugR
 tKoMuc0l50ZJQ42GsYiuuEgedctMnZ/lPbUsDJptG+xZXn92bD8iMeHu0ANX2e3/fEKbK3KfoJN
 SNxTYxbBhTnP2UHV+zn0tn7E/lNESZhIehSVwJsSJq+gCigKGMu7whiR7ujlhni3maOzHb4sC4z
 xHxbjay7PryPF7sLZPcNzGkqf10MVp3iDmT57gLLNdkeiwqhCl0iQxvWBvw4muHVZUJl8Ogq6gl
 6/13m8oIYW3xmNvh+tw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-27_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0
 adultscore=0 suspectscore=0 malwarescore=0 priorityscore=1501 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611270063
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 7H3ZWR6QRIK2Z3PBQNMCUPXPN7T5V24S
X-Message-ID-Hash: 7H3ZWR6QRIK2Z3PBQNMCUPXPN7T5V24S
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:31:10 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/7H3ZWR6QRIK2Z3PBQNMCUPXPN7T5V24S/>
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
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 84 +++++++++++++++++++++++-
 1 file changed, 83 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index 3a9cd5f3ec2b..8e0dd2956882 100644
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
 
@@ -791,6 +826,45 @@ right_tweeter: speaker@0,1 {
 	};
 };
 
+/* WCD9378 multi-master: swr2 primary + swr1 dependent (DATA lanes 2/3). */
+&swr1 {
+	num-lanes = <2>;
+
+	qcom,multi-master-mode = "dependent";
+	qcom,multi-master-peer = <&swr2 0>;
+
+	status = "okay";
+};
+
+&swr2 {
+	num-lanes = <2>;
+
+	qcom,multi-master-mode = "primary";
+	qcom,multi-master-peer = <&swr1 5>;
+
+	status = "okay";
+
+	wcd9378c: codec@0,3 {
+		compatible = "sdw20217011000";
+		reg = <0 3>;
+
+		pinctrl-0 = <&wcd_default>;
+		pinctrl-names = "default";
+
+		reset-gpios = <&tlmm 191 GPIO_ACTIVE_LOW>;
+
+		vdd-buck-supply = <&vreg_l15b0>;
+		vdd-rxtx-supply = <&vreg_l15b0>;
+		vdd-io-supply = <&vreg_l18b0>;
+		vdd-mic-bias-supply = <&vreg_bob1_e0>;
+
+		#sound-dai-cells = <1>;
+
+		qcom,sdca-compliant;
+		qcom,port-mapping = <2 2 3 4 5 6 7 8>;
+	};
+};
+
 &remoteproc_soccp {
 	firmware-name = "qcom/glymur/soccp.mbn",
 			"qcom/glymur/soccp_dtb.mbn";
@@ -961,6 +1035,14 @@ wcn_wlan_bt_en: wcn-wlan-bt-en-state {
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

