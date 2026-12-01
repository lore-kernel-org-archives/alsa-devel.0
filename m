Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A674606A325
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=UgHXwu9c;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hNvIBxTC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NSip8a2j
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 930F86074D;
	Wed,  2 Dec 2026 12:01:43 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 930F86074D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209313;
	bh=xgKenf9M64myubzpe5Vj+niZoZ7gJcEDhr1ZS/Vl1UI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=UgHXwu9cJCvzShETe8rpgJ+8Lx2NPRwQGgvWevR2ydKrhHvT6XhbAStCCwr/+4Utv
	 9Cr5bIBPq50kvRPyhl8OEjMBi3eW66g2K93FFR1F6P0OWrU2Sn6ZE8n1cITGtS1J0e
	 Uf91Y5c7llGw7baadzQNPaDatoNIm84JfdDapBWI=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 65AF5F89E80; Wed,  2 Dec 2026 11:41:19 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 8BC5FF89E84;
	Wed,  2 Dec 2026 11:41:19 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DFAE9F805F7; Tue,  1 Dec 2026 13:48:55 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796129322;
	b=CYuhxIWiwtcVVoZScfohUAS86zb3zmfnUFRtrm9WO/6YS0w9/uQVbc0hIXqiG1uCWRSr
	 WDWoNN+JKoHatUzYgigrt5i3vXOfcfZRQYc3llWrbMaerE9AiNkC8d83Nim3tyWiywTWb
	 EDZ3+Iag+i3/+4TFQReiEqRyZcHZW8PjQz1W/3ZueOZkmy16ZSo+M/F/93+6Ttpaz3bB/
	 bSXnDZd3nfniS06P8Tn8RI2L7te264boZ0wmc0sFjIWnmgZjRZ/SipBWJNh/xDU9Xk0N6
	 uFLRtLixKe3K5GBrHAi3zV9nMhOY5Ldasm2YscOKLW/BgFgzTP3DvCSQ2xpQKAzVHew==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796129322;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=xgKenf9M64myubzpe5Vj+niZoZ7gJcEDhr1ZS/Vl1UI=;
	b=qzL2foYgWpl8vGG8cR0JTM4AkwhMsNkHmhOBbsCeteJW9WXZL8mfqX3y4wZ01k/VdX4C
	 krEi1ZORjT6UYOqfBnQIaL3qOCpcajzFTAWMa1Ekscd4j1NoZKHdCjfTY+JpAJegVfLTb
	 G92zLr0CubXAx53ho+M+XbzCIdgIJwHIOiuxSovITMhyjVyElaY2JzuWFOlvcMTcRo7cR
	 bCRVy1epBp+MKD0+CUXT7QGZV6JZ76mOCV+pOBf2kF06w4k5OvbC5VkY/i9JU0H1/7oQ2
	 SW0ycTUxCLsfYGbvkufoyvZ0yuGV98aWU0jwhyAYgDYKqE2bcYXAsll5Pjn21L36k7g==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=hNvIBxTC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=NSip8a2j;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 0FE78F805D2
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 13:48:40 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 0FE78F805D2
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=hNvIBxTC;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=NSip8a2j
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1AQAhf3856967
	for <alsa-devel@alsa-project.org>; Tue, 1 Dec 2026 12:48:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=wgX1SDVgjT+
	JuUO2+RmGmUy8lTeZXxevsdaO3KUTgRQ=; b=hNvIBxTCElJLqu0ky6U3SK2hBFZ
	6xl5FyMMtzNkoVWoeQg9+4gN4An2uF2Y/gc27sr9CjQOJ8tSMDPN5LzuAz5mQcbW
	Hqk6odZK2F0o6jbpaSzUX8zjbvQOfvmXkWk+3fWXA+0kEG6s8nbe61JYWSyhIA8N
	qyw2qWSECQ3PdSUEu3T1b5biVMGtGptCk7LlVo3vGvUiuOE4okZBvZPglzZJXbxt
	QTbbhYVuFJ1ZKKJo7YTmw+lHdWmlzMkv0kCcZlJ1Z1ni3n0dRySUFoF64VSKHTA9
	DUR2pWVxN7ehNXwu7DP2uWcAEWpiaU0F/8RJw3f+pKBn2Z/uTsp9dyvyNDw==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng14nb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Tue, 01 Dec 2026 12:48:38 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-9211d51dcefso209923066d6.3
        for <alsa-devel@alsa-project.org>;
 Tue, 01 Dec 2026 04:48:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129318; x=1796734118;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wgX1SDVgjT+JuUO2+RmGmUy8lTeZXxevsdaO3KUTgRQ=;
        b=NSip8a2je9CInRAMHXDePVZMZSTvl5/rzps3t+7WM6za68lAKG4GwJc1lcNZjTUn4u
         VhkLmJzAn9aJ8UVHwXlszyF5/cORgUiBS2Dqz8NEuwRZLS0A7gPAHRRQ9MuHDVTYEnZK
         MHSt1v31icRlHZjMBQkbBoT/nBspCuWGhhUooD2zZzbp6f/oBWPvrwTXAqJqqtDj+Ghc
         cKTRtSUA2wS8fP3KVTxneRWKzyaqltk4zLYyb4fwC1M0TfcBKAUBnFRh0DUGemqbv6jU
         P+RNQVPVMeZ5sTcrWoyH36m1iCn1xCYN/iB3QydxEMUFL9hKizc8mwBBL+YWJAa4uw3m
         H9LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129318; x=1796734118;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wgX1SDVgjT+JuUO2+RmGmUy8lTeZXxevsdaO3KUTgRQ=;
        b=D2n7AAm0Tmga9cQD4fAV0rod+3s6845QmmiaSNlFVwQYOmIx84s7cwuW8FxZkwm6V3
         Cab3fLeIIeXbUvcYdjI6DgtpLc7XAK6x5vG7BXs0nZMIUoDDw93YwlkTfPurOO0Q9Yi6
         3UN/Dd5z3o70JfxSPEWUbEbxcnAy1WVWmAGu9EBmVKpTYPzSPTbhcXK09pW+xlZ6sXLc
         vLKnWUTbQ5hzmwCyOQ045saSmZi+G5RSfuGoRdwCjikA/EPa+ff8NqBYgzs+joFdp++O
         2FEOXHY2kUonE05/u/i5leTpZH2VrrSjbeG3o5ulI2ugrT+uuUmEAIhSwKS/UQJqv4c4
         B6Tg==
X-Forwarded-Encrypted: i=1;
 AL+hErGCpDoLLSgHDLsdTpngV4NSLA44JFO8FNo0x36jnzBFgk4qYae92voCYz6ROZswRCl+pl2maS0MRIpU@alsa-project.org
X-Gm-Message-State: APuU4Z9/BZxQ3zRIC1eF42/6SPfy0Bc1jPYA1F38Iu81Jyj4q9QZTLeF
	vrT1HWju2oYZdslAP1lJHynYwa/f/Jm2/VBi40BRmJx1QtyJgAaxHntnKP5QdT1j+krw5mX/TtU
	MXsOSDOn08vVSfc1OXjeE5S56D2Qa05ul1AjbOvMjgeypT934YX9p8PQYrxDKQO7dTQ==
X-Gm-Gg: AZFdTZflcaZV+3MxXilVblqCH2uzo8pcm58n3Pq64CkyCEqGk72RUCUIRYe/lxYdiR0
	lVIucSRHW7NaLYPRyKY1EOcr19iA79WXcA7+BaTn4YHJLBa5yXZP9Ft5glCWeHFLPEC79EErLkE
	+k5F4fNg9HYV7NpH8lMlmE5Ioy6O9NiZKAsZ4cBcasRaykHOFB3tc4amYaImkYcnHo4LW6sJnEC
	ze9tWfue95na9rHVwTszqqPzEYsuUe3pvY1co0eSD9mSschEP1TB2iRHtKpcUX4Rd+Wk5ubeen8
	WJTeBnW35K66prbzsUTgO6bACSmCSoyjuUXoIb26xeh+wrmS9kC8UgIG7wqaah39FrjD2HfC6MI
	jBAS4Xkf3okxwyH0Eg4VI9/LpEhJnXY9ufw0lTqs6ENXJqrGnS+FZVVeErHsi8RJ1
X-Received: by 2002:a05:620a:6910:b0:944:12d5:fd45 with SMTP id
 af79cd13be357-949bab2a96bmr6743519185a.70.1796129317803;
        Tue, 01 Dec 2026 04:48:37 -0800 (PST)
X-Received: by 2002:a05:620a:6910:b0:944:12d5:fd45 with SMTP id
 af79cd13be357-949bab2a96bmr6743514185a.70.1796129317328;
        Tue, 01 Dec 2026 04:48:37 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:36 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v4 21/24] ASoC: qcom: x1e80100: register WSA speaker thermal
 zones for speaker protection
Date: Tue,  1 Dec 2026 12:47:50 +0000
Message-ID: <20261201124753.196748-22-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: W4m_VPKCAAVSjA14XfgS3sOtoIJFz4XQ
X-Proofpoint-GUID: W4m_VPKCAAVSjA14XfgS3sOtoIJFz4XQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX8590l0miGf3u
 tAxcyBfv6W42ZdXtd+GG7F00yMqQ6L1jaLgAelKRt5liEosFKrMkk1eMOalzZagONpfFYqyRv2N
 +3JpW0s7uMPDsA4zYkx7IE4U4JDWuvi6QIi2WgQx+z8dpQmwHugPkly3JEyntyG1hy0nOPMr5QA
 6vxghtbiMkXf8s98XljNc1WrwfJ/UxXnRaxEermw4785op7AUrAixC79U8EbCHoyBCNguTDiZS7
 L/QRcR7HKgEfGXeJYl+mTX29OqIOIHh3+VRCjKNcXrnJRpVag5FqvkM7K8oqkZDjnxUEhzX1u6m
 4pe42I/PtwQytrkVnmsoqPWywlt4tLSanzzheh4JBMUo842SgNdmtvPEzcDysSK4vSjW3QO3DuB
 r0PRtFdRR5EvAk2Uq+Ure4qQLMvPDOQasNsN/xHfe4Hahjs3GSaz6RHJiJ0B9ED57LO3/RKHSzr
 VGm/hte6zF9tUpEN8Yg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX7I5GwY1/RMo6
 MtvNyZHgHYzjeQlMjE5REUCBfapdhWqZnoFDUagyXCQv9mFcEqCQM5oZjVHCeBdRbCYTb3fLTOZ
 VED+2uRXM4hfWBF7m1M9SHZlT96Y98c=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ec226 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=OvuEwESikzyZ2nAUfTIA:9 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 65U3NTTVSVW6FKF7WD77DPCRJCZQ3RV5
X-Message-ID-Hash: 65U3NTTVSVW6FKF7WD77DPCRJCZQ3RV5
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:36:59 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/65U3NTTVSVW6FKF7WD77DPCRJCZQ3RV5/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Look up the thermal zone of each WSA884x VI DAI on the WSA Playback
link, in DT order, and register them with
audioreach_sp_register_speaker_map() for the "Speaker Protection T0"
control. A missing zone is logged and leaves its slot reading 0. The
map is cleared when the link is torn down.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/x1e80100.c | 50 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/sound/soc/qcom/x1e80100.c b/sound/soc/qcom/x1e80100.c
index 3262fa39ceb9..9401d4702432 100644
--- a/sound/soc/qcom/x1e80100.c
+++ b/sound/soc/qcom/x1e80100.c
@@ -5,6 +5,7 @@
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/soundwire/sdw.h>
+#include <linux/thermal.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
 #include <sound/jack.h>
@@ -12,6 +13,7 @@
 #include <sound/soc-dapm.h>
 
 #include "common.h"
+#include "qdsp6/audioreach.h"
 #include "qdsp6/q6afe.h"
 #include "qdsp6/q6dsp-common.h"
 #include "sdw.h"
@@ -24,6 +26,49 @@ struct x1e80100_snd_data {
 	bool jack_setup;
 };
 
+/*
+ * Register the thermal zones of the link's wsa884x VI DAIs, in DT order,
+ * which is the VI channel order.
+ */
+static void x1e80100_register_sp_speakers(struct snd_soc_pcm_runtime *rtd)
+{
+	struct thermal_zone_device *tzs[MAX_SP_VI_SPEAKERS];
+	struct snd_soc_dai *codec_dai;
+	unsigned int num = 0;
+	int i;
+
+	for_each_rtd_codec_dais(rtd, i, codec_dai) {
+		struct snd_soc_component *component = codec_dai->component;
+		struct thermal_zone_device *tz;
+		struct sdw_slave *slave;
+		char tz_name[THERMAL_NAME_LENGTH];
+
+		if (strcmp(codec_dai->name, "VI"))
+			continue;
+		if (!component || !component->dev)
+			continue;
+		if (num >= ARRAY_SIZE(tzs))
+			break;
+
+		/* The name wsa884x registers its thermal zone under */
+		slave = dev_to_sdw_dev(component->dev);
+		scnprintf(tz_name, sizeof(tz_name), "wsa-%d-%u",
+			  slave->bus->id, slave->id.unique_id);
+		tz = thermal_zone_get_zone_by_name(tz_name);
+		if (IS_ERR(tz)) {
+			dev_warn(rtd->dev,
+				 "no thermal zone '%s' for %s (%ld); SP T0 kcontrol will read 0 for this slot\n",
+				 tz_name, dev_name(component->dev),
+				 PTR_ERR(tz));
+			tz = NULL;
+		}
+		tzs[num++] = tz;
+	}
+
+	/* Also drops the zones of a previous bind when none are found */
+	audioreach_sp_register_speaker_map(tzs, num);
+}
+
 static int x1e80100_snd_init(struct snd_soc_pcm_runtime *rtd)
 {
 	struct x1e80100_snd_data *data = snd_soc_card_get_drvdata(rtd->card);
@@ -34,6 +79,8 @@ static int x1e80100_snd_init(struct snd_soc_pcm_runtime *rtd)
 
 	switch (cpu_dai->id) {
 	case WSA_CODEC_DMA_RX_0:
+		x1e80100_register_sp_speakers(rtd);
+		fallthrough;
 	case WSA_CODEC_DMA_RX_1:
 		/*
 		 * Set limit of -3 dB on Digital Volume and 0 dB on PA Volume
@@ -82,6 +129,9 @@ static void x1e80100_snd_exit(struct snd_soc_pcm_runtime *rtd)
 		break;
 	}
 
+	if (cpu_dai->id == WSA_CODEC_DMA_RX_0)
+		audioreach_sp_register_speaker_map(NULL, 0);
+
 	qcom_snd_headset_jack_cleanup(rtd);
 	data->jack_setup = false;
 }
-- 
2.53.0

