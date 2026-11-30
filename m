Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E4B8606A68F
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=lqRI6vUF;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eGTWGaU/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bS1OOw9T
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id C105A6043C;
	Wed,  2 Dec 2026 11:44:00 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz C105A6043C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208250;
	bh=L7Ouef7CQ+7siwjtJGzR0a/xRdTeTLQmGw4bBk5lAds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=lqRI6vUFMlXp63svxn4fxkHS14BhSqpJrJrkpaBULFD/JqwQHWNy+qt4dbh1OJ9hl
	 91IQSLgzMTZGN/IXkCJqr783FGURUu/F1g8MFNvUmsb1h1YUYCSLlu6LFZdMPjbMlX
	 FX++MxOKyUkcgFp4VK9r+8VSNcvKSiMH792dLa2c=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 63E82F898D3; Wed,  2 Dec 2026 11:35:48 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id BC123F898D9;
	Wed,  2 Dec 2026 11:35:47 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DA918F80542; Mon, 30 Nov 2026 22:23:22 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796073799;
	b=cwUvIep7QTYlWR/B6wnKPY8NxNcn2vNed/qL7bKGsIjpEv8ZqbogxZW/55SD8vAPQn6r
	 1yBFziCSyBH8CAOB+WwZIaGi6cZFcMaH5dawcCJVbxF8+Y0jw+osSjBgWWWdP+ukCxB8E
	 jdNG6MKQhF3VskHAcJ3KYZaKN/hs4vT/UHzj2laYqQN5dPfatZdFfAReVxYpteMuH/9CS
	 wBzAJZVqsRfDdy95kfm2An4f0rsoqkvBL3jFH/aVn6ab8p8MSTsCxqofFXPStuVWUVZlV
	 rE0+KG1eZ1FgSdx2jjG/S1rRPIlo5VvZl3CdwEs8N9/cCVovtcIgP3fZE5ntdG3p7gg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796073799;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=L7Ouef7CQ+7siwjtJGzR0a/xRdTeTLQmGw4bBk5lAds=;
	b=caAXQszc2vkikuxcmbikFnhwoOnz30IfC1Q4pWHNo7cfmbno035WUAN1sHPO0vr/VE3S
	 Sty2pA0CVnrCrwQIYLXOUghgZzSf3U3SVZfJRbAPfjZcp03+Py0nHD0Ba1LjAWMjzTLHp
	 8GyI+BUSn+s0sU43rXwHpWBELMhWIIJ5QaANFoUo2noHcdeG2z4PRihPj/f76A2E9bOD2
	 MOv7cSz5fIXUZVr9q0uCHQFhgk2kZ3m/DtnyzPkb1DhoFiP4ohJ9WeWDIw3cQwuoeMBqv
	 fbuTsWgtfDhSPT9ZaOoO2udq+UixH/5qZm/0XQBTLt3YWQyLZjzEsMnkaYUX2b20RHg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b="eGTWGaU/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=bS1OOw9T;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 8A85EF8026A
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 22:23:17 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 8A85EF8026A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=eGTWGaU/;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=bS1OOw9T
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQMFP3186535
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=HIb9xlJIhjI
	9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=; b=eGTWGaU/d3Jn2uVUXu71YxLwI5E
	WuoAa5w9eLnK0YcCVJVyu4kamJKBb5MOGO0cq2cVgOeGLlDRptPU34HPVCPXD5KK
	JoluqFFsxWrVG71qCVCp7VJRvKApgrqz8Jmql0KMl8CVzQTkCFh/EBoQk6Htw834
	0YhVKxx8gjQvWhgWM0NvyDI02tBQ++Hx1omqUNmjQ7saGaXI64NfG+0LETZioeIF
	C8G6TwgNmuvMx3hqAeE75sMR2/XtPshL5hxrd71REUU7vcx9KhMSQa96gHM97tqV
	YPa7nuZXaWXcWwa2GLEiNp2r7M+WcihYzjXTqICffqqZN/kq2nZz1KASTLA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfu9st-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:16 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94a37bdbae0so271614685a.0
        for <alsa-devel@alsa-project.org>;
 Mon, 30 Nov 2026 13:23:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073795; x=1796678595;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
        b=bS1OOw9TXkf0h4VUP+avyF4tKYoVzrJJLxZBADQu+RUWrEzWgnvs1unQ5NMMSL6VkX
         uHG7ueSNxW/lA08iws4XZqPH/vIfjbSgQHua0+YA9aVeItKx7MogN+TfP2EupeCsc35q
         iXBvu1+IoRjI4q0MPLZCOVMYfPk6FnNGTrtPFazcZ/ECwdDJfAPlGaM8LNYg79dVBUOP
         cyfjpb7TF2XzX3WsnGXq1Dq0nbiEWFbmI2jpPx8sF+Csj1ubWjispZ/DbcGkBE4pu0jI
         Mo0tVPLWHhQkXt0eUecdUCdZch/Az36r2D53F9pJmeafXKvivKptergwwCwSsTlShZEt
         S5TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073795; x=1796678595;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
        b=r7gcUncL8ST4wtFVHgjhU33hVhLeEgcffCau40visvnMDF+npVbJbKGSAVaVSBBjO0
         b7tsmawJkEqXbDVJqPeFkd/T/XLm+V9YjikDAjtgoGVzGEvnHZ0nuWeeu7yp3Z7uIdTV
         0BmPBGfxxhd3HvOa9Kf2YSecizd3/9OZMEfGgtYcRc0j5if/cw4Jy7jXLd8dGo1nSP6i
         1SQmvP2yjbUFaAcXrzxTDcuxh7PHHvMeOiHGtB3MXJ8ybGuUVtkOPdlXVBDQW+22uqbl
         4WRU2svVJkOO8ptts+i34f7OmZLb51+WsTZUulgaXpoIBCGum2cTsScaEVSpS/sSDj+B
         snOA==
X-Forwarded-Encrypted: i=1;
 AL+hErFu0ZchcjVgA49xa7Eo8tOLki0ysif7yposQc99s7KshEI6FjhEOAYBzgfoxBMDr4bmSeXAh42vxZrR@alsa-project.org
X-Gm-Message-State: APuU4Z+72jVB+GvtO68qhnGcIAgzVN+AdVj74ttN1rLGkZaFnBp/nvWJ
	jTAV/6bqTAgwU3/Cr4kKIhG9WAXfF00Kj5X3VG340Q/gM29bN+KOrQo1Dj9aA8j4wjs1cS/iw7c
	i6Yofqw6LVbuKECJuefhFhuwJveT1YjTHWqHi7Jps1HEl3G/pAYrDCpuX8/3pFxTYWA==
X-Gm-Gg: AZFdTZdlLPeGyr8r19F0OmNEg1W3VnR6ZBNEhsO6qkaKUw9b4MuqnnGm7pYfzBwZjpt
	Miih0Ywv9lMrp/tB84uAG9SRVPJl3b4JeH9kxsXoAjbL75QTROMoubmGfNvYaiMEzvMrZ5O92EG
	7Glo95vN1j+Z+GLEmWaS7BlX6kOPDu7ZIViEQ+bnwFjV1jIeOGVCneXuM++VwM+7ghskuCk+r6f
	VizfHLOAs67AmZAI2AfMcG11jkqz74hMB1dShQO+6z/f9R8a1dcBeVz8PcT8p17GUvpNSR8l2Q3
	Ns3XZuFMDKZzqW+tGftI2fs8ukW3IQbDDAAyj3E6cDQdux42pFqj0O6Y7nv4NAu5sd4wB+pjwm2
	+kunFiVqgEa6aP9DH+rU0bKPw0m9dywM31SGyFUmCvgC2XfNJrnxnJthkjwFAcncW
X-Received: by 2002:a05:620a:454f:b0:949:b9db:f736 with SMTP id
 af79cd13be357-949ba9c69e0mr6200936285a.25.1796073794993;
        Mon, 30 Nov 2026 13:23:14 -0800 (PST)
X-Received: by 2002:a05:620a:454f:b0:949:b9db:f736 with SMTP id
 af79cd13be357-949ba9c69e0mr6200931785a.25.1796073794537;
        Mon, 30 Nov 2026 13:23:14 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:13 -0800 (PST)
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
Subject: [PATCH v3 03/24] ASoC: soc-dai: export snd_soc_dai_stream_valid
Date: Mon, 30 Nov 2026 21:22:37 +0000
Message-ID: <20261130212258.7376-4-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX97Uqj+Da1rCR
 fYcCDykvcZdcSZ0zocxI1G8vNkj5U8QaI+LKli73NLJcXJV2BQ9Dj20qoXM1mlnZ8y7IF1w9S45
 kN+TzaoTnQ54hzqhP7IEiwytgn14zdM=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0de944 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=cE0UM4t--Vybx2cbpv4A:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: W_vd5LICiFWlmCMiWNglnk0p0NpeD2xX
X-Proofpoint-GUID: W_vd5LICiFWlmCMiWNglnk0p0NpeD2xX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX8A/1/5XlUz+U
 I6VOcQEsiPEYYTt9EhkuHYcPnnjGMrlECVoq/MiQvcyM53LEolNBhBh4LoC2wuHwZRz2WKmE6qA
 cn6mL7MaJ/ver5xmu0gdJpmOzJZd/Y4qgOs25UJxGQ5j8aQHKkrf8WsZ9k+f5M8O4cUf6FMlfKE
 7YfIwxXoV2lEY7RBcCINJbGcmBgdkmuByIXQx/5ZpgF6qCAgIubQJi2O5DDiJJv92/1zXrpt2/F
 u/c/gzrF0FBZ5abLucprBMKB3yVqKgp8JsKL+0iijo8v9SHHndH4Pj3f94bU/wizipniktco2V+
 4nbYnK6Zfh+oTel+gN7jGrXHVXVNB/Zpb9DrXYqPYmjlZkE/mqy8kA3jgLU0c3oi0n3LeU1a8ys
 dyE1MqwrmQCKp3rSgSmlp8KXgUMfYJ0y6Q7EO7lcOSSUvRNt1DXNJ2gzm5jIDY6jgXgq/7A9nsg
 W6om/AZgwcYapEDkMOA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 242MA24HMTQKTQCBLOH2HBUDLRJESK22
X-Message-ID-Hash: 242MA24HMTQKTQCBLOH2HBUDLRJESK22
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:33:44 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/242MA24HMTQKTQCBLOH2HBUDLRJESK22/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Modular users outside soc-core need this helper to filter DAIs by
direction (e.g. the qcom SoundWire machine driver, which iterates
codec DAIs on a multi_direction_codecs BE link to handle each
direction's stream runtime). Export it.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/soc-dai.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/soc-dai.c b/sound/soc/soc-dai.c
index 73aea7291fa7..8224f12d0fb1 100644
--- a/sound/soc/soc-dai.c
+++ b/sound/soc/soc-dai.c
@@ -706,6 +706,7 @@ bool snd_soc_dai_stream_valid(const struct snd_soc_dai *dai, int dir)
 	/* If the codec specifies any channels at all, it supports the stream */
 	return stream->channels_min;
 }
+EXPORT_SYMBOL_GPL(snd_soc_dai_stream_valid);
 
 void snd_soc_dai_active_update(struct snd_soc_dai *dai, int stream, int action)
 {
-- 
2.53.0

