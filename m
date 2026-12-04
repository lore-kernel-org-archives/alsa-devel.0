Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17BCF606A322
	for <alsa-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=CQXY6LlT;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LyiSYpv/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A/1qytqY
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 8CC43603FC;
	Fri,  4 Dec 2026 20:47:04 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 8CC43603FC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796413634;
	bh=UfqKKCd6Wkb/jZATRjWlH7heySmY9SjTNyyZul09LVQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=CQXY6LlTD/6EU8ltTeszNaYugrLUVc2ahbYWut2oLP++pKVGHBw+Tbx9Ht75nmU6s
	 Ep1NxYp+0CbB07FHtQ42HSl9Q9x9rJD1JsHpT/UCLWrzLkIB2EmVFXWBKxkLOMzcqJ
	 bZf+EA8d3uCg9QZKhKCYOWnr5LQlGsqw1r/3aIE8=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C654EF8970C; Fri,  4 Dec 2026 20:42:35 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 12753F89725;
	Fri,  4 Dec 2026 20:42:35 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id F3D9EF805EF; Fri,  4 Dec 2026 12:31:53 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796383912;
	b=lXnfeTzfW4I8qKa4rQ7R8oJW2vfJsmDwsOznM0uMZAhDb/Q63uLcoIQ5T9ultkI7Iu/O
	 CaoElBh6CfHKRoiflCKKnp2drceAsD8VBuASYt1lFSL2xX7hqj46GMDyNXGP29b1duYuP
	 iif3wSVaY/oB+weIAMYCfNkTcH6v9r1TCpsqvo/cqWcG8H6NVFJKlsq1TMGL3l6wPvVmD
	 a36SKY5w4TmHGYqJ5zndLLfxDfVHtDa01KRP3UY/k03LaYeidaQVxOKlkYvcL+BQC9Yhl
	 8ge3GZwf1HZHcccLi9e9iNVYXJU3RBqAUQoO8VISuiVFAZdcRT/gqLsLUU37Ks8mYbw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796383912;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=UfqKKCd6Wkb/jZATRjWlH7heySmY9SjTNyyZul09LVQ=;
	b=aCW02NK6ANmOoTmCHpK29J5yfTtuFfFdPGDK7cPh32taHnALCOlztqyVYDi4NP+UTc6k
	 5IloS7+K5vWiLC5bPZdVktG2xGlvT7rzNIixCyfm1panncY22H/MnkzP0nXbbqbYzzc24
	 gPGC1RfmDBDx3OglJmuKVYlPloac4g8n5ULZ/Tylz+CSSfDd8GwJcvJQgKqHM58itTmxG
	 hbqc5C1UHt/Sf4CbYKMSr8qR1DImy8pqeksYBNOfC6PB9lwPmHx79UADmGZpoHSAohtnC
	 He2LgSHgU7YImHtIhH/K8Q4i863/6Bl/rv42Itme+3In/eTC2xGHhyH+u/2iiSrul4w==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b="LyiSYpv/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b="A/1qytqY";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 5F348F80587
	for <alsa-devel@alsa-project.org>; Fri,  4 Dec 2026 12:31:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 5F348F80587
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=LyiSYpv/;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=A/1qytqY
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4BIGoh2756718
	for <alsa-devel@alsa-project.org>; Fri, 4 Dec 2026 11:31:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Y40gGs9NnNb
	34RlNPhfUqkLfGJOoZkYw4MxaimSHgR0=; b=LyiSYpv/fZevDIo88div6VcOfCW
	CwnxNBbNSayMxthZ1IIBzXv6TmleYT3LIuyN8v3DkvwnDIVptS78KjPYiMi1o+i6
	VDlJ/xt57AzRx3LV5cKco/dieK0NNyJizH0FWtDRet7j7w9hqm+787iCBlSpamyv
	v7FrVuO6XTOwaLRh+dV78EXZUUu1tB9o674ZZa2O3tM+So2DQHrcjvuSDXmFYcCN
	buYzwOKGYXWk0Pz5JNjTlRT0R2qTIfpjItfm0UCoxXCCcYQPCWoDbfCS5YlZJeD0
	z0Tih4uaH0voTj51ANyJ2i0cuifubYOoEsDg3MWiFu9pTyJ2yKjoVzTSI4A==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com
 [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r13ct-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 04 Dec 2026 11:31:49 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id
 a1e0cc1a2514c-99e0b2d9ba4so615074241.0
        for <alsa-devel@alsa-project.org>;
 Fri, 04 Dec 2026 03:31:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383908; x=1796988708;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y40gGs9NnNb34RlNPhfUqkLfGJOoZkYw4MxaimSHgR0=;
        b=A/1qytqYyInN6VsmtK39ExEibTF7QaWpnsN6mxeK2zcjup0UDmvtqnqqh4Mb2/qh4b
         bRp2SekoisKgiBjnhvfAxnOnRcaB+OZUO4CHBE32C6//Q0eg8I/6Us8IRZFRlsJYVYjE
         Cxf242CNbw/B2E7m9kc1BOtE3JtkbknwvAboFj5TCcTDjOKy8hmpjBfJ+maKbo9mw6s5
         m663GWAANmNjbuYGoHoneoQyeZJv4yEadgc90jIZiKqSbFY5Yq7il8i67NeuFomOzTum
         8cdFoHfBTQTxgDdINscoa0XXIa9faVOzXIAUVd8aEDhekpUCrXehKnN/bGhTpKNdteRB
         qi7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383908; x=1796988708;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y40gGs9NnNb34RlNPhfUqkLfGJOoZkYw4MxaimSHgR0=;
        b=jowhogotc82frOHQPODuLZqqiC6vEqsXex3sOuIX1h3RWzsVTIHJHovdGxnVBE133v
         eigP1lgs8k46CV0LJ266+2K7g1vi3D3dpoX5Pa/jiRqgeMAhCe90mavmAQqr0onfH4f3
         zifrc2FnDZgQpfRXpivXHQladzr77Z7i7bx7USE5u/y2bpOSNGkaWRRv36EUjlM3V3c9
         T7wP7HZStuN+2AmyREIn1cemy2dnsxC5LSPjErcC2bmeGCqxCwkdinCQ3QnNLdg6kpLS
         f96naKmR/8a/ACJs6Bai5DQaf/PWJRRoh7FMthARigUhmIqndJqun4IKADFsYiZC0kob
         i20Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFgnb8UM2BXgDTcaYXVhDMNidB5z5rg515kErGlpBGtZ2jPVMPmXBbnx/n+LcAv6HMPe4Jmdb3pgqeP@alsa-project.org
X-Gm-Message-State: APuU4Z90C+4PpwVdh32Z8L7iIYGLCDnp9hoRiCLYIFHhzqHy9oHrLZOe
	cdrkDanwLcHQufJvF+qTOLrshUcyH7sutQ1xHnPgPGEJDesfASa9cUwEU8hc6tfxej23hCeM4s1
	G/iB91LkAQ2LVlf7vSAI5Of8qN33cf1lMwUYN7fnp2+tbZpNbCjhC+7rZIch/qwDIvQ==
X-Gm-Gg: AZFdTZd3jFWOpqEKzx1Zgvlx6co7x4t4YusXAx8/tVr3lerJ4fgPR5F5qrkqrQkoYls
	cVTwirh7ZL5RLa2ukZ8jwV5H5KFdIxKEbiLJ/mqkZ3oG9eEDkMEkBySXBm7o6XX1DDZbive+DQt
	6me0Nd3qiQ21ibfjytDZcAPOlKHWWRyidxoMBFuLD5yZe+aBpzn4z1Bs9G41pdfYqFLeWm5uxFN
	icruetMFEL4phyn8/IO2Ro/X09c4A8uKF23Ok1moRaf/7SdTWAxjKydNCVR+Gccd2OFP53LvLyH
	jp9e6vcoADd5yVZx12Ejd474WHUaPkAdYo1gjjQcQSFhUPAiQAKFXhYVi/UZ3jY7X8INbOLZ/In
	/uWVeAOoiNuiYvC/sK4uofJtba/xWT6gAW0nMwSrBb5z0VbJ/sVz2rHe5KlhSNH2r
X-Received: by 2002:a05:6102:2ad0:b0:7c3:9982:67d7 with SMTP id
 ada2fe7eead31-7daec7a551bmr1387677137.16.1796383908525;
        Fri, 04 Dec 2026 03:31:48 -0800 (PST)
X-Received: by 2002:a05:6102:2ad0:b0:7c3:9982:67d7 with SMTP id
 ada2fe7eead31-7daec7a551bmr1387634137.16.1796383908092;
        Fri, 04 Dec 2026 03:31:48 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:47 -0800 (PST)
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
Subject: [PATCH v5 17/24] ASoC: qcom: audioreach: pin SPEAKER_PROTECTION_VI
 media format
Date: Fri,  4 Dec 2026 11:30:53 +0000
Message-ID: <20261204113101.1141644-18-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXwA07pJB8hqe7
 Fx3Qo+O6/0fTZj5mbDxHlJRyBhgXOlqblU3HedFIXWuOg3eJK/nm1nbWWNfsgMYvq9x8KZrkkMd
 +wg8jtqmXJos1KJt6s61Kg02F6mPouXhPj4aP/YwY4/VDoha7qMzxOca6uJjR+VN2GfmPpAdgAj
 /NSoqZ/tZD83Z4EO8R5jfi8VowNOeR+dWZGfX7+gLdDanAoJ8Axjmtc12rnGSv1QFrw4VZTFb7t
 psTl663i/tUq4teTMqn7YFzLO8KnLgTvF5iywlm3MwOLRv7jU21+ME7M2dExcvKrbJRUWLAagu4
 wyhPLz9HPcN4KXN1Lg9KNFerT1EvEWWMy6Iizkh5rxS9NipF0s6k+nMvPdEyk0mj1SG3NiT6US8
 ID9gFYwQMtNnOE6dIDxOtYe5cmCPXURrx+8eAg4+iJIpMvnk4ydaiyQ8jhD1lpfYR/ApuMVxXQw
 ojHNa3gboDelFbalflg==
X-Authority-Analysis: v=2.4 cv=VsC2kO2n c=1 sm=1 tr=0 ts=6b12a4a5 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=2Irll14qWxTS2nb0BqIA:9 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: PBxXaPA6voYnMOEERfO3OVcrHzUDZj42
X-Proofpoint-GUID: PBxXaPA6voYnMOEERfO3OVcrHzUDZj42
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX4KUGFGt9MaQI
 kdnznibvqtUz2FnY7aMFMbPx9lnNdGk77iEwf6A+iTUJsw0uzczSYK0jeTgK6WAexgTMWqGdmUI
 h4S8wMQ6/TA93cjp1PVrR2sEeyslwAI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 bulkscore=0 spamscore=0 lowpriorityscore=0
 phishscore=0 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: EXNXPFJMDUOVSNCWLR7XCKXV52ZUXMEW
X-Message-ID-Hash: EXNXPFJMDUOVSNCWLR7XCKXV52ZUXMEW
X-Mailman-Approved-At: Fri, 04 Dec 2026 19:40:27 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/EXNXPFJMDUOVSNCWLR7XCKXV52ZUXMEW/>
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
index fd803d6ceccd..d1f6cd2b6635 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2064,12 +2064,41 @@ static int audioreach_speaker_protection_vi_static_cfg(struct q6apm_graph *graph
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

