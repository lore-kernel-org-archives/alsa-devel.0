Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E183660A262E
	for <alsa-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:42:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=tICg69Ih;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BwFv4fjf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hn2draeC
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 5C1156036C;
	Fri,  4 Dec 2026 20:42:25 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 5C1156036C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796413355;
	bh=T1prmQjZ++4RTUGwDStXOr0ro8h+1IvIesqplIWBtcM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=tICg69IhNKorGWz3Cv0P8MOxnBU994PlzHEgfv0JO/Gvh7zt5EZPJD/ZzhXjzZwQ8
	 0XnN9eZ4tfBtQEH648KzfuPS7RVWK4hhl9YukidXAPPXf4GAKIRSvTmWpbL8RZDImW
	 m4NqlAZ07Z54wFNWZasFmD1VEEUXWpbN0SaqcKbg=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 29AD5F805B3; Fri,  4 Dec 2026 20:40:48 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 1DB6AF806CF;
	Fri,  4 Dec 2026 20:40:48 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 052DEF805A0; Fri,  4 Dec 2026 12:31:32 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796383888;
	b=Zmc1Xr7HvugY/KGKf1mtYoTjZAltUIm32U7wJ5aO6dwgGAbEzKbX3UaSmtIpgZ33ubxV
	 4Ff8awH1AQdNf26b42lPzespcXX+qIlEgSQbtfuvxzV/68QftcHLgaFDtBsWYnz0dKtlu
	 xpoJekMAhn346Q8Ws4ak6mQ557HIRi0HmXaj/PuMmmyYkVzu5QfcwH+i4W8RblHfCsbn9
	 tuRj8ZLLwLE85Vjc4M8yk7369aSK0VQfatNVh7KU9VpFC1ZNGj0KilipK66Raxh8Km1DG
	 J//E0CBvYpU5IsaAJSPgWYvgPKEqVC2pwdN/hoWDfTWreccP6KZ5hbBoChvB8E5ezRQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796383888;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=T1prmQjZ++4RTUGwDStXOr0ro8h+1IvIesqplIWBtcM=;
	b=mwnSaWtZPkJfh19BjJeNmkhXBytmaW5yMBv8gdi61UxQ2JHCbXTMNzLp5lkPgW/XRL5R
	 BhWhxZjXXsHcGNvUg3S7N0AtIX5AamKWpNiM0vm7i2rNUSvccSs9HZ4EFNhvWNJds6FgL
	 l/NM3Ri8A8PYL9bg6lCbsGcHO5Nk4V3ykB4uuQxNLEFMbNMJCNBbcABJJUjbI/upkR0fg
	 +DiFAgEq5hScfqkNOqBzaERMlYMcqJ93NgoVLLERPnPJsGmuB82g1LfLe1R6EnHu3jyNn
	 D+n14PRuuX+Y04h3p8lg9p99pz7bxkwQzC1xl1xW9v9T3k7CZUur4+w4qL3Fsc3D5JA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=BwFv4fjf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Hn2draeC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 71E1DF8055B
	for <alsa-devel@alsa-project.org>; Fri,  4 Dec 2026 12:31:26 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 71E1DF8055B
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=BwFv4fjf;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Hn2draeC
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4BIrjh2325429
	for <alsa-devel@alsa-project.org>; Fri, 4 Dec 2026 11:31:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=dq0MT/nhP9k
	yrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=; b=BwFv4fjfVzlW+b8mmcEz5LCR0T6
	rxXzBPdeHk2AVOx/lvWj40iATTLIjAKnGBdR9Z4qXZnajG5P4CXCoAoRjs0E9WOz
	dEGREpBjGaN+pJFgnbJV+o/k5NxUGNJLzHQbZYlLEWcqL9Cnfnj2vN/DxJoyXVS5
	2k01s2cQBD4S2/J7qIbuxZFHjrRBT8cUYZXRjpL2kvHIkPhPMtt2PZRQXoBa1cjZ
	GujUo5KGJ/+BzBB2CVBey4Npr01N6ea3pnMjD0nbRbZmn/aSSYU43Zuj0JuYW42Z
	955RmagcSAlLDoXWxFWsZGogpNlWBqSmD+sdtVChDvB7orv/vDQPB750fcQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com
 [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8nh42j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 04 Dec 2026 11:31:24 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id
 ada2fe7eead31-7d8f1605f88so106582137.0
        for <alsa-devel@alsa-project.org>;
 Fri, 04 Dec 2026 03:31:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383884; x=1796988684;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dq0MT/nhP9kyrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=;
        b=Hn2draeCzWx1TKJH70YiFg+/S+6lN9wB/ragT9RBtXTzIX3iazeZp030Eme3/ahL1F
         MUdt+FAf80r3tho9mg6XKxfx/5S5kEGcqnsxqw7/DP9wGKGEGbRgq3B1M3Kt+WxuB8M+
         +MLNg7nPyXw5u489KXxd0oxqQx94Ph2iYXmLR1fHfQ4yzVhjRB4rihjcxIJtw8o4KyrY
         RjHh97HFzOPtUBgtg7+rwiHyXjJypx36qsl2OefYRtiF62Rn6EdLYGU+XM+cS2pn8uRs
         k3FMm5VUvfLyLGxkpIcIG3v9v3afAHyajYdMzYneXp9pgaCd+rtCVqYjLKQDm0I4Y0e9
         8w0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383884; x=1796988684;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dq0MT/nhP9kyrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=;
        b=Q5yfRXXjlrGgkD1NqMMfnv7SKC/dypkSkqBQpKlu/bGH9t9Y/i8lLs+6sZ9Pmn+XUL
         ZGe1DyY0nJIWZYrf6+JybvpU+kWA0EucaAXlaAuqIMUsBgQPg10K0CzYIPcp6DT2V3K9
         sjQgUaSGZP3mq1SM3nOEhH5md7Zon54OjvBpvfKviXxfN4nbFx9nO5BeHaTVpQckB4nn
         aF89AjCkFiopNmPCRVfvBRQrerlNApDcZuznZ8ablIv63aej4RqcnZ0yOmjkKtZIpnRY
         iK98ipax6DrqWITsyjKd0NA5AFMFXDQZsc3gN5c/p9N5qqP4kDrDdEdY+17NZrYy6Bsl
         d7RA==
X-Forwarded-Encrypted: i=1;
 AL+hErHMGngInpslia4ytQRk61KB2xf5mrpXUQPc4UbI8GKEl3AM+69QdK4kXzetwRvYWcjUUh1zAQGNDbpj@alsa-project.org
X-Gm-Message-State: APuU4Z9bc1KhekQc5rfM0lc9RwHGpBMmkEh3Rp1DoNC9gTnIeIY2B3b1
	twIDZg1F8r/m+k5NCqgSNK3eXFOdnYGltfi1GEucYkaweXXc9lPZKjNz/4CZsuMf1L4kYIX0azB
	Ait+AEjMWU1PpGP4R6qUtKPyZUzg3MQ9dwGE3F9VuB1d+O7L4tq32QOCKZR6gC1yS6Q==
X-Gm-Gg: AZFdTZeD+7mfXfhNkIXJCdB+vPNEVnemsDcrNvPAApjKrOQFkX5ejKCXTMUgLN9SV1Y
	v7m2fQgVmQQvuvXOqHxZ0Iq/XTVfKwpW40T1hRPPqcU/yoOlTsn5xPRkwlVvyEe7/isb1EwD+1N
	wv8cjFGUGgCV5v3n3AArvg2bi3MsC4M8hl04IOeHNlkx2Mfh+y2egzi96GStXJrYi7yGFnEKdOl
	jIuoBfZjzvyJALJmoAERQTx4U0V1KegAIJFvhvdwQmZpWcgtS0Q8Tsb3PsAtwzs52tBt45CaLu+
	wcU2Adh31SncGDmNEsqq73wgX2GKpkIHsZ47xsX9gCAX5nlLWUiisat4iY1lwaqVAfxqoskIDAh
	tECwddtZ0ZEKlE63pWi04i05R1Pv7ee+2X5uYOWnauzc9lh81g/BAVo+Yb6dvAAyV
X-Received: by 2002:a05:6102:644c:b0:7cc:1a41:20e7 with SMTP id
 ada2fe7eead31-7daec740ad5mr1087859137.7.1796383884238;
        Fri, 04 Dec 2026 03:31:24 -0800 (PST)
X-Received: by 2002:a05:6102:644c:b0:7cc:1a41:20e7 with SMTP id
 ada2fe7eead31-7daec740ad5mr1087824137.7.1796383883680;
        Fri, 04 Dec 2026 03:31:23 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:23 -0800 (PST)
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
Subject: [PATCH v5 01/24] ASoC: soc-core: bump MAX_DEFAULT_CH_MAP_SIZE to 18
Date: Fri,  4 Dec 2026 11:30:37 +0000
Message-ID: <20261204113101.1141644-2-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: cx4xSqFWfYSygzMXg4-vgPy6NgvxiLE_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX11koCqqWq8NM
 QQQ6azgOtt59N987WrDhjkgKaTZgBh2OxLtwmu+ZZB1jR19d3Mt58hfDgyJLJcDfLc31uDfAFq6
 hfvTZgBhvlffHZf2VuP9ry+uQ0DEtFs=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b12a48c cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=yC-0_ovQAAAA:8 a=t7f8eNB_dtoVRbBvnb4A:9 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX2DFRD/jnannD
 Sl1Ko39aZaCNYtuRg0hWbQySDP2si23Wia4sldf3UfN694d4udJ5fN2WgyVPRGtxfj2boSxxXux
 MbY4JF5Dh/SLNk4jdPDOTYqkBe7cCO0fRuo7a2lfn1y0z/z1D3ukP0DNRWnH9pA+pwUFt9zzBr0
 va5laryt56s0+zRAlE1AkgdLuexhHTr2pj8HHecg282763LaSG3iozA8V0eBjLoRnaJ+TKPo8zd
 y6yfhymJHKEzN5B9xlkJMZ8awm5uE9+lSlrlsdN6VACovuxVusy5Fi0xfBLpbKYswBts7ZqeQFy
 T9tIx1gy/IcFPg9RKLNoq29bocEL4IDdiDDNJTYlyimmr/ynPedvYGilIlAxJ01n9v6tteMGwqB
 bpqSqbwsdGPCUSggcXXhn4th1GzaJbJO+QmrE5zLfxitG7iqN/aX63GAOMBrQg553ollh+9pamV
 Flk6x5U+i0CNtoVhDhQ==
X-Proofpoint-GUID: cx4xSqFWfYSygzMXg4-vgPy6NgvxiLE_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: FERZW77M5LRGUWH2FHEK53QCWVY5QYYW
X-Message-ID-Hash: FERZW77M5LRGUWH2FHEK53QCWVY5QYYW
X-Mailman-Approved-At: Fri, 04 Dec 2026 19:40:08 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/FERZW77M5LRGUWH2FHEK53QCWVY5QYYW/>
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
index 894a81b2d983..29b1e7254f90 100644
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

