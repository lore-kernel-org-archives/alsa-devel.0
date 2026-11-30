Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA927606A339
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=aoghtzBe;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IIEmpOW7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZinfO3Wu
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 6025C6048E;
	Wed,  2 Dec 2026 11:48:26 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 6025C6048E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208516;
	bh=qgwS++xtglZXobqEV5C2UCcoHW5KjOEGKDBuT2fGzFE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=aoghtzBe6AoVa1fh/r0WHSQRKTwNcX7aCrixgwtWY2dqrK5QdcebM2Fdt+Wzm7Zak
	 bD2BNAALNfpRKLRqpuUsNmvDjgbEKxR24w0QK5opJUc6LqUTh5/FhhQswXfO9gVKJk
	 iZFM7dKmKKSOuRotklvrE9pOKsuDt2BOarohh144=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1F7E9F89709; Wed,  2 Dec 2026 11:37:29 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 631F4F89A2C;
	Wed,  2 Dec 2026 11:37:29 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 28F6DF805EC; Mon, 30 Nov 2026 22:23:48 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796073826;
	b=a+8ZqwTtSBGLqH3YyUOD3V3Aaixo5RVosn3PpMH/9LuS1zY/pa29MNdM/K1rvHIlt0Xs
	 E6IHXJyI5gVmvRMEIaKK/dn8qD0MiR4JvFHdqmyxI25N3XwB4iXaIGAyLeMVlX7HUMgBy
	 D7VVwDsKQP/TNnLPeobbVrmjZNfefJrq5V9vNUzjW56EVcBRkOERBbWUXb0ciwp6qq+R/
	 PGwII7dicOOeYwiR1wy1HVOqaD+lR4XVJV2O2CfuYb/DAsSR+ktwqlWF1L/Jza3pgvbTe
	 iHJw57vuGDJ4UNl6i+4qhDoxe3UhUnqGD48k2KmESW8I4KOrz2M18czKg5fF9gnEzeA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796073826;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=qgwS++xtglZXobqEV5C2UCcoHW5KjOEGKDBuT2fGzFE=;
	b=CHOpWKHkz+gvk+KW7oP2HBhqMMVHuA+/1IQicgiKC0ftCfRNTIEnPhfMEKKKklUcOPk3
	 53AePghyZH4wrb7uaYKpYYcoLMpvHdSususkLD/3DWP4huCD0fogku1C74mjWyNdAO8KA
	 hdmESuHAQZZ0RJrO6N6/aWjxvR8yLvq4OlFTUp3f5XepgrFMR0shYYu7tLOfgyOEwalhx
	 iFSlTy98qw0+VYFmfZxEMd9bu2d2EJ5nu0h9s+MWYTurQ3orgzHMGrdY1zqQIGKLw92Ta
	 A/40vCTt1WMe2EuoV97i86c68rEGmzen33LhTZjU+uOw3kpaWw4xcMLoF9a075tOrHg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=IIEmpOW7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=ZinfO3Wu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 32CF5F8021D
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 22:23:45 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 32CF5F8021D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=IIEmpOW7;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=ZinfO3Wu
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQEwB2032752
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=OJ/t3yJRSO/
	I8Krm7cGvb9xURXfceDUgpjT74EYPghA=; b=IIEmpOW7h2wFnAN7YzuTh74sNIK
	JNynQz0sLDR+uArbpPLWb8NyM1bP2byX/GdblwRdMPT7RyE0Bw4QKoECW+sComTH
	gjPkNWC4mgC9YVTGPWoiTtNvqk7RC3e5p4ps+mZRh4cjt40BW0EuGS42Rb7ceR9J
	RGwqXrxmybEAJoYCB6DVW16somQGhCnAv7PYP25XohNBfA8rTknHEo0XeK90Wcwi
	GAPFKFMZUn6qiJvsAY0SVxz4jNriuhsl/sQryRWkGI5M8PM09tOAk5AbNZYNKcWE
	lrtywTPhMUbLH5IZTWaO47sfXQ1lsh/qjX86AjUAxfzZVh4RNyFgGM9fg/A==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx0hmf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:43 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93f32050e72so2363319985a.1
        for <alsa-devel@alsa-project.org>;
 Mon, 30 Nov 2026 13:23:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073822; x=1796678622;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OJ/t3yJRSO/I8Krm7cGvb9xURXfceDUgpjT74EYPghA=;
        b=ZinfO3Wur7xulGPsoIxnoscMfwug9Xsd3oMc3C6IrHAFc+Jks9ZLXvYv3+jQjym8o/
         +XoZHQV6GenpXdnX7bQzctvKS67yKh5AsbPrrgMQXmS0Yl59h6vvw50bRe+mXfV/tgvY
         P5VkHgv8n13XGjsQE4IO4EfnWJBb1FRkzWDNvizrgu0OecoR71/P7C/Xa/znRM195Oll
         SH9SNAdM38zrbRDZ9emOit6GZJrkMhnhDy1GEfZyoywiNo9JaODLAlOlc1UUzqKeMnqx
         98SUeC2eW4Air1n3MVxKsEmSHPyYF1xLa4ZbgaGdxz29k+yhjZ+ueSdxRRdnbuWJpX1a
         jSLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073822; x=1796678622;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OJ/t3yJRSO/I8Krm7cGvb9xURXfceDUgpjT74EYPghA=;
        b=MzFe8Sg0aGqVDPSgs/+x7BgKDSKGUoaqWYCgyHeBBXKZ0T5af3N95SIE0dTfeIOYr3
         rrsSHzxCUopGUMDwvnBKku7s5jMz7jC0xppmiUI4KnjhK6JAgY/f6F7We+9KKNRZg69U
         IC8Bu936c8ONTWV1c58bdSlBKfxUIVdrdHIYp/3DZuEDtIrOzhXrzX0kOf12Gpnz5aOb
         hAC6/uB0y9Bzy/ojy+xPnneNjc+n8wrTUU0c4x1vpZG+k3q5NmvE6aTmE9PVj80Qm7B/
         pDPRv5vh1xuzH1+4W/VrYPYOhHemwX9vNxRBunSbew1HK90XDJNomCOrnUMftc/TDewR
         roiA==
X-Forwarded-Encrypted: i=1;
 AL+hErEcEBvu48/Akrv5Q/DUO7UwVDq9mwqSoqOhhaEYLot+y3sNbZfvDjMNSNLeESwVA3VtJWirtc4D/pB9@alsa-project.org
X-Gm-Message-State: APuU4Z+MTad0t2F1j38USkIl2w2LuYn3+q/VS9Zqdr17FCIU6EONM8oQ
	4phk+Oid7QUU09mz3tHtnZGux/pLLSWnVC4WvSJN7jaGkbDKmK8Cdo0o0c+JtD7M5DBozUARaha
	4F1cjzYVGbaBCuPbMTp1y1tGb97oMJEbXSuhGmSKwPIyMSzFuLptyLDflwNqSVyUmfg==
X-Gm-Gg: AZFdTZcMZftH2YSe4/EjVv0KUrWg0ugcwh92qW1jTmKRm6P+KNOPfWdml4RNubD9pge
	N19Inwiai+UmZuQ34sfdf5Oc+dbOuilbEcyrn6HoV57wnNB2F4tBZbzXBbdS1yYVkjTaBt5i5/S
	pfVDk0tVVpYKPTx5LR69mVnuWXLcO3xlaw7FDVbqmT1WFfTsVzk3E6PwzMsO6CSwDKcPD13w16m
	NyPzhwqUZG368zEznz+fbSfs4R5Z5e0U66NEM2UNefyUL83n7qYRpPXAjeb3mlI9xCCMVSlSQVc
	JIQKvL4ZX5TL6LCLuOeBOrok/A6xoLcF42EQSd7PRz9jSbsU/SHx69lFN27cCYsucINm9jykNdD
	ARltFoHbsk5nYVfMLElqsgJhmkISzbyzhzAc+K2i2FBuGfCVvLcj+ynrzH0woSNnC
X-Received: by 2002:a05:620a:4453:b0:93e:c12c:fbba with SMTP id
 af79cd13be357-949bab47df4mr6359673685a.71.1796073822084;
        Mon, 30 Nov 2026 13:23:42 -0800 (PST)
X-Received: by 2002:a05:620a:4453:b0:93e:c12c:fbba with SMTP id
 af79cd13be357-949bab47df4mr6359663885a.71.1796073821479;
        Mon, 30 Nov 2026 13:23:41 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:39 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ravi Hothi <quic_rhothi@quicinc.com>,
 Jaroslav Kysela <perex@perex.cz>,
        Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 17/24] ASoC: qcom: audioreach: pin SPEAKER_PROTECTION_VI
 media format
Date: Mon, 30 Nov 2026 21:22:51 +0000
Message-ID: <20261130212258.7376-18-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0de95f cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=2Irll14qWxTS2nb0BqIA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: 1GdLrs-3u3O9C63bwfvGWy8BGqw2NO9m
X-Proofpoint-GUID: 1GdLrs-3u3O9C63bwfvGWy8BGqw2NO9m
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXxJoXI5v3MIvH
 TE9jiuTQ3cvqY86N/CWNr9lHhJ3mv5d1ZlJdrQkoe6mcv+gmxZ/AGAhWdkGMl5b+izRekW5CSGO
 it+o/T8QlWL227DT2Oh7sW6uzVlXFII=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX1/z8dITK0B3o
 ruaQesQ6zX5G+dpZlQCbQfTn7XV6nJvZ2jt+I8sidkcja5kawlnNoFtyzZPa0U0oynI6J36Eyzc
 mxInIWsISO+oI+fr/N6ULKICOEuOVc9H4Za5AG4diPpzy4+eE6PRVD2Yi75IbYRP2+lQA33ReEt
 LIZuyVAmMmAE5CCeRmKvvieNhIzN4u1BQ5LbjIyo9bmLlr2+dX1HruxD4hR4YEFUpqemN9ULCgn
 kAG2CpPdAiUM60jpa8N6t7MB5RU39HfR9h0JKEAxE60ehGMGA/D6dYWZCiBaK+9rYoNNZMdTyoZ
 n0+lpL2DXt5STFu0+SwVoZyuIZ4+0UZ1ln6OOc5z0iumFkiB0LH0mlnI2AlGcNwW4R63yZI4+rc
 kC2gsSwVs7ZDlyUn0MQfypTNI8ysEJtwFmGYaBM4UDDqnP2ejKcgnXlf4w4LQk/tqtddkpraxmI
 kZkJTI9eRA7uy8q+Oww==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 24PMMLP7OW72525IFZNG2ZTHWXH3NZF5
X-Message-ID-Hash: 24PMMLP7OW72525IFZNG2ZTHWXH3NZF5
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:34:51 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/24PMMLP7OW72525IFZNG2ZTHWXH3NZF5/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

With multi_direction_codecs the speaker protection VI subgraph is
opened with the playback stream's parameters, but the VI module and its
codec DMA source always run at 8 kHz and 32 bits.

Use those for the VI module and the codec DMA source in its subgraph,
and keep the channel count, which follows the number of speakers.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 436d33ea568e..97d8585a287b 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2084,12 +2084,41 @@ static int audioreach_speaker_protection_vi_static_cfg(struct q6apm_graph *graph
 	return audioreach_speaker_protection_send_static_cfg(graph, module, "VI");
 }
 
+static bool audioreach_sg_contains_sp_vi(const struct audioreach_sub_graph *sg)
+{
+	const struct audioreach_container *c;
+	const struct audioreach_module *m;
+
+	if (!sg)
+		return false;
+
+	list_for_each_entry(c, &sg->container_list, node)
+		list_for_each_entry(m, &c->modules_list, node)
+			if (m->module_id == MODULE_ID_SPEAKER_PROTECTION_VI)
+				return true;
+
+	return false;
+}
+
 int audioreach_set_media_format(struct q6apm_graph *graph,
 				const struct audioreach_module *module,
 				const struct audioreach_module_config *cfg)
 {
+	struct audioreach_module_config sp_vi_cfg;
 	int rc;
 
+	/* The VI module and its codec DMA source always run at 8 kHz, S32_LE */
+	if (module->module_id == MODULE_ID_SPEAKER_PROTECTION_VI ||
+	    (module->module_id == MODULE_ID_CODEC_DMA_SOURCE &&
+	     audioreach_sg_contains_sp_vi(module->container ?
+					  module->container->sub_graph : NULL))) {
+		sp_vi_cfg = *cfg;
+		sp_vi_cfg.sample_rate = 8000;
+		sp_vi_cfg.bit_width = 32;
+		sp_vi_cfg.bits_per_sample = 32;
+		cfg = &sp_vi_cfg;
+	}
+
 	switch (module->module_id) {
 	case MODULE_ID_DATA_LOGGING:
 		rc = audioreach_module_enable(graph, module, true);
-- 
2.53.0

