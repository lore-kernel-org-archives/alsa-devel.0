Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D234606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=TnXXby4X;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pmLM9Qxp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VP+ZLRi2
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 90EF76034B;
	Wed,  2 Dec 2026 11:35:15 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 90EF76034B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796207725;
	bh=m2L1Au/d5CWrkvxWWqiXf6jUH8VWqoEJPE8pOGg7sBw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=TnXXby4Xs4TAWjgZDHHY3cO+LUFo3ryC7fKL0biYte67GG0xhJISD7HcfknxEH9oR
	 b9VuoYHayrMAMnI83EHn7mBDV71/XnMZIqq8GAUWq8D9p+UqPzOEqWrkr0m5TFW1fy
	 V03jwN8i0zFgICTOPMoP4vTEIB/BftMiRJfR/Jzk=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2CEF9F808BB; Wed,  2 Dec 2026 11:32:11 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 45DFBF808CA;
	Wed,  2 Dec 2026 11:32:11 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id CA01EF8051E; Thu, 26 Nov 2026 19:38:32 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1795718312;
	b=Y+dV4nRyt1HmghD2UAXJJnyaBGXRIgnjkpeDxQLHyVHte4u1P4+4NMEDAaqNlDTIMM/c
	 +bm5SwXOhaKUOZBdX7hEQ6VvErbKifsOrk17oPRJQGEhBWEMfegMRCeXo6tYgvaT8OEhx
	 ko5NcKc/5nP6NOAfBQBh6pbOcirx6E3aSUuHZLTz4Xr8XTocKGtfPhNE0Pe+EJCAg5YSg
	 zUuT2o4D4eBLjzdnBNQR81yQZrYf0JFPyHvdPuwy925PSVH/qv7cxurkcNZrA8r71At07
	 m6w8CNCxlKjiqW2A+Vfp+bhgW1poZ5/oSQQVQeT1kmxE71Y43WyazADJnbNEdVSOsmw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1795718312;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=m2L1Au/d5CWrkvxWWqiXf6jUH8VWqoEJPE8pOGg7sBw=;
	b=ZcXZVM5BY3S9xvFqw1oppbSSYi+0dYRExlzKlv9Z5HiyeKXQOJyJg2n7U9+6E2k0Hdcw
	 FHscB6m+aO3erOsgP7mEJ7c3Q3gsTxbDaya+O4NYfxA/um0BpFDStKgZt2j1MGzGCxELB
	 if7oc+sSUPOhzoeUEQ2ifETCrNOtW8OvLh7xzKh9GXzd3iFJDVsWg/3GPIC8bZg6OdGkV
	 9cx4IgvZA0fcS90RCE3PmikjoQSdN1ZdwxOZUsayiZBX0yAMiYcnBpIo9A51TtNkpXhsA
	 z51Fn8K3lK3wnbHR9I/Gs5G4k/YqZm2DG9BE3U0GTcW8F/kZk8LgZrXCrHm+RUYevAQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=pmLM9Qxp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=VP+ZLRi2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id AB06FF800E4
	for <alsa-devel@alsa-project.org>; Thu, 26 Nov 2026 19:38:30 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz AB06FF800E4
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=pmLM9Qxp;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=VP+ZLRi2
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AQFv5Pt1208026
	for <alsa-devel@alsa-project.org>; Thu, 26 Nov 2026 18:38:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=RjJP/yVn5Zo
	3ETtO6OpLswGKOSp2VwIJzOn/FhsZnys=; b=pmLM9QxprgnHqvs1HYhjmUu4WiD
	p4LNs5nPNpj+SQHK9NtdgTLQOu3BKdFpqJpO6dw1mHsh+5DVDHENEWhdVhNhhnwp
	j+xe2Ypp7LGldnqPoJryS+X5w3hez2lP3z6dMRpPb23MboRGF3V+PeDKk6ZFH1BO
	A13twpH9ecuCJrKZpzuEt93AU8Vqb8zIRk2k6Ujox9nH6NkBcWS7jYnia95AMo7S
	Rbf4affIblFzyKdoSFfMTnOIi+2Dksvu/KVi0ApZ08ph88Kc24wlKvyvmNUN7lSC
	jSaRZoohE6vyt/DVhDh33TFIw1UqzJQpYGDzm+BkJg/XcytBLGaM2eOCy8g==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j6gne27td-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Thu, 26 Nov 2026 18:38:29 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-93f2c0e6653so341575385a.1
        for <alsa-devel@alsa-project.org>;
 Thu, 26 Nov 2026 10:38:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795718308; x=1796323108;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RjJP/yVn5Zo3ETtO6OpLswGKOSp2VwIJzOn/FhsZnys=;
        b=VP+ZLRi2yqmPr0yTNn2X22QVTW7dFjsOFBpWj9o2oH4tpxXsXDW1528I/0iHwC8lGN
         /QbEFMWgHBaOxrPaTkfTY+Htkrrf6IeZSv3PQYqKFayVWRr9290Ru76uUllAjsp4laqg
         v9uFdftVhwcloh6Qe4zXZ20cqMKAZMJeunU+/R03tm1hluo89ZHiozS6fboE66XEiTrg
         wDJuzjH13kmox3oFn9XPlY6pMo0eIQrN7pyLO2R1Wg8yy7ED2ALLIq8HoQinMAdCaGij
         Y6/27K+JopHw5mJ2+HJ9cUEOEpd1g2V0ct2WKjh3WavCFmoJdNcY/aU+Ps88Q2LKPWem
         Uw7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795718308; x=1796323108;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RjJP/yVn5Zo3ETtO6OpLswGKOSp2VwIJzOn/FhsZnys=;
        b=2KLH4jpbNyIEeL0ExbqnAu6UrisYC+e9UvE/kOi6eQ/htfYfZwkv8eqgjj48WkHnnr
         WzF1s0I0zDfa1zc8WtEzIv2SGofTcGFXqN4F9VJt/7KNQSe2c3RxkJh2Ku5IRZUcgC2w
         bZglmv/wx3woeW27H5VnCCVz6i/VTxGeJgVPq0X3tJ7mG04ChhN5pFtf8n5ju7SAdi2W
         flClfEd2XE0UAe2SU9P8NN1KW6uuY3YOX01HjhzorKdVeglUHrZeBG4ebni+LIQ6JgxT
         bL+S112BnKuykiodDeoJVXZHaKqwddAZGMpb8QLNs9PlciByA6B387dWBLpuniOqLTOj
         cDBQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGRa+jlybeXS+uIDUx7T9yHBvHaawI3PDGVcLDSqbi4xdaHg4AnDNlpvNvqkEX5h05aizidmTlpw1Wg@alsa-project.org
X-Gm-Message-State: APuU4Z93FJgCDHMzrZiyeanuAE4b6tUybVi5xyp7Q63RmbGelsQTpfPe
	229Srstfj0+RQlLOfRYQw0V4xk16Rf8TFhew7+zuh7Wp0wePqZvyTm9xJg6C+UfQgzvGCXtRHQe
	h3TvE5U107ImRPIuAqsJdXyn3Q5WnfaOr8X2dADPVrIx57euPEUTXt6xNR/dAlLhYiA==
X-Gm-Gg: AZFdTZelK5NBI0cLEop/bQLaGBiXWPiJ+TPVHzse//R1gzp1KzhWfO/Qnuq5h8/L+Zy
	fBd6cMnOJYZa+tZ3JStqZvsUCeV0FjceSGrIRQtCKB8J1aJpOuhhDUFY8Zwi8FQi5U/XawxCic/
	VbVT8cMlqpYTjN4JMxOM9R8niPx6DJWoymxVJ8dqeqx05poznuf80Q7+AbqypzGa7pqanzrwl/Y
	fj3cqwQnu5ulkjHQBDwtZ7wHQd6XtIGBMComSXmy2lV4cAbDKV9ltzJYm9Hbn+wJ2A504kLlkTp
	P8cA6Q6SnIZhq/x3IvdJcNVdQGPA5fF6E/kr/rmK9DdxNHyqQq1cAG9InymJbM5pwcWW/Cqzz6P
	qn6HcBGpq0VdIkCtXqeevYPKJLTcigliYiLcG/nQwEvYpP0OLqOqHqX0o+VM1e3t1
X-Received: by 2002:a05:620a:8089:b0:949:6d95:f62b with SMTP id
 af79cd13be357-949ba9e753cmr3683553285a.31.1795718308435;
        Thu, 26 Nov 2026 10:38:28 -0800 (PST)
X-Received: by 2002:a05:620a:8089:b0:949:6d95:f62b with SMTP id
 af79cd13be357-949ba9e753cmr3683549385a.31.1795718308034;
        Thu, 26 Nov 2026 10:38:28 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb895f7bc1sm239659035e9.3.2026.11.26.10.38.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 26 Nov 2026 10:38:27 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: andersson@kernel.org, konrad.dybcio@oss.qualcomm.com,
 abel.vesa@linaro.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH 7/7] arm64: defconfig: enable SDCA class driver and WCD9378
 codec
Date: Thu, 26 Nov 2026 18:38:06 +0000
Message-ID: <20261126183806.172485-8-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=XpVvqlF9 c=1 sm=1 tr=0 ts=6b087ca5 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=Lb-CJUeqFN5ILZ2-pT8A:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI2MDA3MyBTYWx0ZWRfX4+o9nAwJI/k4
 R92uXOElseeBNvvhUhCQERnCh1Td6zF1KXYNpJFycR6zbBaCZs87lH+3+0jR0/yoPcH3uW3mu2u
 5wU9gVbPYE1Ese6r4DogH80pOzhaTNtin6pB8e930sDy/jgpMpGFtVJhou2GzsR95fJZp2eLHE/
 qdvzDhgekoQiLHyNmu74hIxFIdBuEcpt/rux7Fmh48DVNJqnTc8WPJfwgpslLGflPUT2qufgoRI
 aXt1gy/mo0+SftcLaY8g2WABfEffwa4QTaHgSUG76WYzppmFn/b/33zmAe0ovVv4PRG98Ev6BWW
 chg9zTuP/ZBK/fDaYnab+HhxEvUw9OylbZ35l+bMcn3Xvr76UcvfT6+dhH3lcX27N2Eoiwz8xOg
 bT9dKscKl+rU6U7K3be0GJ5+oGrbmlOmKL8wh1Syg7qYHgH/xZwxGOPSu+hSxqdfr0aEfdS9Z1f
 g8XGNiU4SNfW5dheovA==
X-Proofpoint-GUID: hneoUisNXXJBFqNTS0bMrQnAFr-O5IhJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI2MDA3MyBTYWx0ZWRfX9Z4+bQIERWZx
 fuCwf1+GeMxwizedB0Mdvr2M/V7XYO4c/0lvyGf+b6AFOlMZ1VoTrh5zge64ABU86KV+qG+hzP+
 zaeNOmMTGjsTG72GBMgMy0aVxarotwo=
X-Proofpoint-ORIG-GUID: hneoUisNXXJBFqNTS0bMrQnAFr-O5IhJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-26_04,2026-11-26_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 spamscore=0 impostorscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611260073
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: DXUGO73K5BUGFPBTOKPKZ53SLGGVJDVP
X-Message-ID-Hash: DXUGO73K5BUGFPBTOKPKZ53SLGGVJDVP
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:31:03 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/DXUGO73K5BUGFPBTOKPKZ53SLGGVJDVP/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Enable CONFIG_SND_SOC_SDCA, CONFIG_SND_SOC_SDCA_CLASS and
CONFIG_SND_SOC_WCD9378_SDCA so Qualcomm Glymur-based laptops have
working headset audio out of the box.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 9c5b64f34a22..86b33019eaa0 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1184,6 +1184,8 @@ CONFIG_SND_SOC_RK3308=m
 CONFIG_SND_SOC_RK817=m
 CONFIG_SND_SOC_RT5640=m
 CONFIG_SND_SOC_RT5659=m
+CONFIG_SND_SOC_SDCA=m
+CONFIG_SND_SOC_SDCA_CLASS=m
 CONFIG_SND_SOC_SIMPLE_AMPLIFIER=m
 CONFIG_SND_SOC_SIMPLE_MUX=m
 CONFIG_SND_SOC_TAS2552=m
@@ -1194,6 +1196,7 @@ CONFIG_SND_SOC_WCD9335=m
 CONFIG_SND_SOC_WCD934X=m
 CONFIG_SND_SOC_WCD937X_SDW=m
 CONFIG_SND_SOC_WCD939X_SDW=m
+CONFIG_SND_SOC_WCD9378_SDCA=m
 CONFIG_SND_SOC_WM8524=m
 CONFIG_SND_SOC_WM8904=m
 CONFIG_SND_SOC_WM8960=m
-- 
2.53.0

