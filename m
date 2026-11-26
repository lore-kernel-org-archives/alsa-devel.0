Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15CB5606A323
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=KdGP/Sql;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kuKqrbZP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bQ3av8WW
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 35C366033E;
	Wed,  2 Dec 2026 11:34:58 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 35C366033E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796207708;
	bh=7cLVfJ5owO4X9qdK7Pr2tHHP/2bUWwbJamKImEhWJyk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=KdGP/SqlGVftlMedENofVlBz6DNqySd8/SbK1SK5LcwCRhwI1cQaOGQtt5mkPjRpd
	 j2jBjMEvuKY4lSnJMwNhzsH4PuGOLx6NdG+BxBmWzrhrOqOV4hnUhCrz6WHFdR9v7z
	 NzcL+3kgMTYnKGurKjgyvCneq9FUn41KBF/EgwQY=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 7877EF8067C; Wed,  2 Dec 2026 11:32:06 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id C95B6F80864;
	Wed,  2 Dec 2026 11:32:05 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A8BBAF805F4; Thu, 26 Nov 2026 19:38:32 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1795718311;
	b=NXcmj79BIJ6RBAvipCPxCgymiWnvhFDfBuKf007wfpYvj4nuNgF6UcbrjQTN9XIxQcp9
	 mjPvZFXsUixWBftrdQPEAmMiBDZ3FzRkOHbCc9vddzuZ93O8s49BGBwFXXfIirNaxlotl
	 hrsNQrpIB+czHk4gvcw6wByRnR9ge7MNA9ZHrM6pC8FxfuVp8tQXWGlD0jpjPTW+8XAR1
	 YSQdkUlWwM98v4248rm8FVb/UQou1xW6Corp+ewG4yzl0bEdX5NhNjK0lY/r9JJ2P64N9
	 AkyZ6oup9UN6fKRiI6uyt3GNLTCiyZ81kUWmLL+MeAuWbclh7yt8k7EeP5z0CTlZONA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1795718311;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=7cLVfJ5owO4X9qdK7Pr2tHHP/2bUWwbJamKImEhWJyk=;
	b=JtB72jVECgC2lEO1+9IbT+pFkvM6ZXhl1nwyJ740ENOXHaVG+nuN/cTbx4L+susfnVlb
	 YtRuUF/hWet6uGkKey66eqN6Th2uGOx5FBvkR3BVZPdlAGM2sC8L0rzBXBIqFy3IvWppr
	 3PGe1/qoymEYr7yQK/G2VEBYxpCLSyeu7yGvbs6dXN6FbD2e4ROgUZuqSRSfVYmGGMwDM
	 S1qymAF8W9klSLcdIpApHvxEaEenS2eyhRJDe0UrwQWpxy20Yp3jVAq3wUWWKfCHK42Sf
	 bMw7nqhCsfGK4s5/wDjdUupBSVh3t2qDw8qefh+TupA538FaP3EBmAMFE1sEYxAHFgw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=kuKqrbZP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=bQ3av8WW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 4A725F8051E
	for <alsa-devel@alsa-project.org>; Thu, 26 Nov 2026 19:38:30 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 4A725F8051E
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=kuKqrbZP;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=bQ3av8WW
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AQFuDTf2068431
	for <alsa-devel@alsa-project.org>; Thu, 26 Nov 2026 18:38:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=4cGi2mqS1eP
	+d2+ISfQymAfpmIUPzNrK7HG192QkGOU=; b=kuKqrbZPirNfBCfa3QKN6gTP4op
	6Zxyk82dv5sDJdlZuOh4mP2Wg1EwwkQ1J6in2wE5fVMaAJM5wbBtVnk1t4cZ6PVv
	d+nczlGzEUj+FG8zV2GKyS7RxlT5VOPt/ZVPxRdAIpwA8YVVbetWJ3Aa/Me2EumR
	/bKRdt2ZtcgKb+YMYX3KqQ21b3nxG7NjY7c/psBtz1kYe/UJF9+du8AND6yorb99
	Cyr922awU32Xy3jVCI1LDOqNU72RlfIzCzZazFgLoMTUxV6FNFVRpdWHaob1Bf0H
	qh7MT9GSsgJmFfSxFSiD+x2pSPYxg8tnj668KIEaqfEmxb9PCudep1cd9iQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j662y486w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Thu, 26 Nov 2026 18:38:28 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55bc8181defso129250811cf.0
        for <alsa-devel@alsa-project.org>;
 Thu, 26 Nov 2026 10:38:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795718307; x=1796323107;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4cGi2mqS1eP+d2+ISfQymAfpmIUPzNrK7HG192QkGOU=;
        b=bQ3av8WWMoAvzNUXvROI62G7W9lhtMH6Qjc0tSW0dbsCANkjAPLiLvjN0tGh2XAsvr
         l/Awqwnaz+VGRpBR2DKlaA9SzOLkXrgcE+3mGLWGwoMcT0cTuzqhfGAEK0K+afBO8hlI
         8S1yi1UA3RRISSPfa+LLrT/60M7PJAbZP/WKwJNa5KzuZoRiwzwCfL8jaR7X32k57cK8
         89IOUEvGDN8IE8OgbQUloyeEQomxgCQaDqlw2LAcf4oHzdsM2Jgs847bVNhvzTdK375d
         BrMEancMWrEZvVRp9bxsXbfhvQH8qcNVmPPM6m95qxKnrddnd5nLeZ5oj/AuFZUkgbR5
         vcPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795718307; x=1796323107;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4cGi2mqS1eP+d2+ISfQymAfpmIUPzNrK7HG192QkGOU=;
        b=XXzNU6B11uh2pxSN8tms9uMhKYx23WSZQ5Z74sf6ouocOXDNNFHkTSgLI8UyVbbnf3
         HPkJAMxbKFAOhWwzl0A2JkW4xwcCmms7k4CT++0UNADqadXZ0FnC3bbHTM45aBGcTsNy
         FTHr5JjqnGvuq0NbEXIed2GwIdrdkgelqocWttGJ9sB74yNnfJo1gmzVG/FuUQEkzYZN
         YVn2IlPIV9Pk0iHaRRgb6Lx9G7pWhH6/X8BRD2h/WvpKPaNhIHuA6zROqr9kakX7lI1s
         DJrD+zo8Kndagwt8X7MYRzU1t16icWt0J/o/BjzxrLC5nriGT08lF4RIt/2lvyOdtyyG
         Vn5w==
X-Forwarded-Encrypted: i=1;
 AL+hErGt5Uv9R7Ni3tCftajHeNCaF4XCv3xDZA8HzpnGG6iIpWs9PB/bv9O8MtXxO+Ym2ySvFj7oQBYLn1Dw@alsa-project.org
X-Gm-Message-State: APuU4Z8/K2n2gT56bRqf7vonAwbuWBC1lz9dLcoAszrznbypJTE06/+Z
	zHNBIWMXfYPXLIjMKnxbKqNk5mcQSuCWCnCfqiJfZXZ4q5Srj2vCqw0vOwv28t/1F7jmv855ljw
	MmQwKRVJ93qlhtQ5diTli7TJBLpS60xo9QmsaRIv30BD/vXZxBybrjcm7iK06KA28jA==
X-Gm-Gg: AZFdTZfRtzg9jQA9Ik8ZeOn75eqRLmCYfqFm3pCxluK2y8LpKAInFZQAxwzMZR1hTV/
	ey61mfQtsekI9OjQ56QcP35GFg9k8/Ca8uHYGStBfnV33/LE03jSwwnCqQH5e4yOYPfF9RFZPUX
	w3i4JH9OS6apJeDoxG7RbnaqAJkHI7GmHPmCieYkooigt8YA9XYQQnqY3sz0WVDp8EfAcMD6iR9
	S+JszqGEMpZBfJX1qneD9NbSKf/jWtPnNlx+duybVfOUqt4mt6VgzzIELvZ1cPUtBl3axvJ1N+6
	2+3MCO6eKVL88ZOfFjDNq/Qj/+j3NHvRzqzx0QyPdmzowvqpjDqTzB9iHsJTZ/4L/RkfUPHhbev
	yT+v94CTqMNgo1WxEcjmIgrwgf54sJ1n22G7S5qqFnWUV9EyBmdbmzX3eWdPkuzO0
X-Received: by 2002:a05:620a:2a12:b0:93f:1d5:9973 with SMTP id
 af79cd13be357-949bab5a6a2mr3793963585a.73.1795718307212;
        Thu, 26 Nov 2026 10:38:27 -0800 (PST)
X-Received: by 2002:a05:620a:2a12:b0:93f:1d5:9973 with SMTP id
 af79cd13be357-949bab5a6a2mr3793959185a.73.1795718306758;
        Thu, 26 Nov 2026 10:38:26 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb895f7bc1sm239659035e9.3.2026.11.26.10.38.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 26 Nov 2026 10:38:25 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: andersson@kernel.org, konrad.dybcio@oss.qualcomm.com,
 abel.vesa@linaro.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH 6/7] arm64: dts: qcom: glymur-asus-zenbook-a16: add
 DisplayPort audio DAI links
Date: Thu, 26 Nov 2026 18:38:05 +0000
Message-ID: <20261126183806.172485-7-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI2MDA3MyBTYWx0ZWRfX6Nbsr/zGVSGd
 CXKXx2ZD8qX1PQmL9XmpCrxMjTSMve8AszBA+oJfSXOB9Qpb4NtGosPR1Hxe6uQdYDk+dQq9wor
 X54VFjD2t99dl/D5R9cY0KDjcNRt7ZXvKx+YQm7sFnC4m8X/M1hKg1Ik0ap90PLKohU58rF9xyV
 KeJkALQ2k/Q4PeNNA4FOR68CW7nMVpqjjb5WA1/huEDMdyFdLzIxKBo0ylGvNRTMU7jCLJT3b9+
 ADLI/OeIyPYEj2jJPluK0Jqv6um18beSul59U+z7v37k3WO17xJ4MEeOqRcY4cI7HRFFnI5vylZ
 YGuFHUSAOeOjMBc/QEqPImUJdiqG4Roz7A3DV+4a0m+Cjkva/yjuJhaK8+LcfWVzIOk/H36l0M1
 q5j19C4BdHK5047HbeLMmqHn5u8N6xqP6ZQf3eZKYcPoLQ2qtnzjJMYyWx5HYGwtoj2cwBXYVSp
 i06ISQbv0jevg9xB5fQ==
X-Proofpoint-GUID: Piy33w7AmQwAlz41uDoyRzIYnlqiRNSw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI2MDA3MyBTYWx0ZWRfX3ias1QFfKNJi
 Ps1LjEI6qczLL93aCUiwjQFTNXjPxKX6MJLayRuYxlI5epAQpmmFXKOjArNsm5dVyCEiogYncj/
 9qbtfpLyKHHGRg97sGlfoLkWYOgTtEk=
X-Proofpoint-ORIG-GUID: Piy33w7AmQwAlz41uDoyRzIYnlqiRNSw
X-Authority-Analysis: v=2.4 cv=W/KtxhWk c=1 sm=1 tr=0 ts=6b087ca4 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=HyG63--OPLWJJjisoYgA:9 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-26_04,2026-11-26_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 malwarescore=0 adultscore=0
 suspectscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611260073
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: UBIWDL53WPCDP65K7URY66FCQMZOOY6I
X-Message-ID-Hash: UBIWDL53WPCDP65K7URY66FCQMZOOY6I
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:31:01 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/UBIWDL53WPCDP65K7URY66FCQMZOOY6I/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Enable DisplayPort0/1/2 playback DAIs on the ASUS Zenbook A16.  All
three DP controllers are already enabled on this board.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 .../qcom/glymur-asus-zenbook-a16-ux3607oa.dts | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
index ca035f10dc6c..70efda9ba2b2 100644
--- a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
@@ -343,6 +343,54 @@ platform {
 				sound-dai = <&q6apm>;
 			};
 		};
+
+		displayport-0-dai-link {
+			link-name = "DisplayPort0 Playback";
+
+			cpu {
+				sound-dai = <&q6apmbedai DISPLAY_PORT_RX_0>;
+			};
+
+			codec {
+				sound-dai = <&mdss_dp0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		displayport-1-dai-link {
+			link-name = "DisplayPort1 Playback";
+
+			cpu {
+				sound-dai = <&q6apmbedai DISPLAY_PORT_RX_1>;
+			};
+
+			codec {
+				sound-dai = <&mdss_dp1>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		displayport-2-dai-link {
+			link-name = "DisplayPort2 Playback";
+
+			cpu {
+				sound-dai = <&q6apmbedai DISPLAY_PORT_RX_2>;
+			};
+
+			codec {
+				sound-dai = <&mdss_dp2>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
 	};
 
 	wlan-connector {
-- 
2.53.0

