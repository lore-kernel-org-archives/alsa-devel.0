Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7066606A322
	for <alsa-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:48:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=O5iNgeYb;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WyKVjhwz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dglIY61i
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id EEB02603F8;
	Fri,  4 Dec 2026 20:48:22 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz EEB02603F8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796413713;
	bh=HvZfO6NhAi/GAbgP5EBie54h/qsaorh1uNzpTesokdg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=O5iNgeYbUlL2/0ZydcmyloBrq0nKh8JIDSyn04NdPvyz32cKjTvb4VPzc+vnjjiEm
	 JIkBXbgPAiEcLnFwjsEb5Q2RJ2H6zIsIJG74SpsCAQKhB0v6r/bCYovjWQaGnE7YZB
	 ReJvbGgYuORdNSRujnIbt8pLuPxSQdh0hUGchXIY=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1CE2EF89784; Fri,  4 Dec 2026 20:42:58 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id B0A0CF89790;
	Fri,  4 Dec 2026 20:42:57 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 60B99F8055B; Fri,  4 Dec 2026 12:32:03 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796383919;
	b=Ousc2U00F+JY7DMA0Dg8BH8HFDtHwttpOGdMkXm7l3H7JF5GdzJsrYhOQLrUIUmMdQM6
	 MT2yInbjvamqhbHIeDrn5o3igxt/5a0DW4tt7tXMEL80ZyqEZuJr0lRgUo0z6TQl0U2t4
	 MhjPT6CGTBtxZyNGT1wcxb0atj1DQGas6q4S0gPlkI1ZjjdS+3SwRm2tJPiNmnmjeytzw
	 y7nDmckLM6oWssMOPw6LNoUXOdzAlEBEc0IYcDr6blj/QLOiKG3BBEmzFkUuZZbYGwy2/
	 v5RXWGoQt6SbEJ2tIUxAStrYy7RcXb9Ctx725CMF4E2uHiDWKelD2Ch5U3LlnSnzqPw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796383919;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=HvZfO6NhAi/GAbgP5EBie54h/qsaorh1uNzpTesokdg=;
	b=quj5xTHNqTz0HZyK65YC1v8nfxbQyjiUz60QRge1jNfpz3UW3H2fUhOlNbpuymklcq3D
	 ceLFGEVUk8GrmbeXJPijeR5Gw8LSvrgiZ0Y0HqpeWSwnJhvIXElDdaidAZsXfFBblWiRg
	 esJucZx34JwTghG40TlIdV3lrN/vkFbsOjOGVCZMokn/FLbLtuCBdx9Qmx6PrM4WwgSUG
	 FezLnaNhekqI0HEvCQbq95O7QmmQAarHXgiyx4qW6Doh/++oWG+27nuTJfVixfutG1rYp
	 kv5mA1l/2UEqUIjE413irNC3fcbZumHsGPRjcNul1C0syhmj2uMiry/Q0RXml6LGT0A==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=WyKVjhwz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=dglIY61i;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 29883F805C9
	for <alsa-devel@alsa-project.org>; Fri,  4 Dec 2026 12:31:58 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 29883F805C9
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=WyKVjhwz;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=dglIY61i
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4BINnV2861902
	for <alsa-devel@alsa-project.org>; Fri, 4 Dec 2026 11:31:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JE6OeoeYruh
	y5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=; b=WyKVjhwzgI3Br1llHfpbXOvv3As
	OYgwmjs3n73bKy9DTd/YQPj9RA9SZA4ekzVkNcGMdEubK9VLePbNi2ajUyyWGOUr
	DE8F8wWO6EXLXa5SXckHVuVewIvhP6rDs2wCVgqHLSq0rIW0IZisgEDoqLpjrmK5
	EOMre/wqx9C0Vrja74qNv//Gg1wm0iTyUAEpdemq7RlFEBO/X1xziAwVjdeTIKmP
	h2JiKRSyXZfCz91qh0HX7XDEt1Tzx99aZeGjB8phOaYcbJbgs/yclk1rjm/9UBYU
	XRDIPvQedEu7NEEraaDIq9Zxit71Be18gR3LLTDiLnDhPuuhYRPQOkyojxw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com
 [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qh4ty-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 04 Dec 2026 11:31:56 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id
 a1e0cc1a2514c-9806756ea40so547790241.1
        for <alsa-devel@alsa-project.org>;
 Fri, 04 Dec 2026 03:31:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383916; x=1796988716;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
        b=dglIY61iSIKWLdda7vWFdFrCvGgaG5/qI8J0iNOhn7zWQ+D3kXQPQC8szLFjv42pP8
         jT4ALwoP4Kb9jgAyGW5IcbcbBln4TDmHSyzdTbW9X5lq6sKN9OeFrThfhQBaVdDM51J7
         HYP0RbywBUK3hygWhX7b3HEjO4wr/oZTVbW40/k1C1LALXuCVjc2ogUB9+kYPLN8AhFp
         3TnlKEhnFM/fYtUJHxS41EKSybcyUYv5M9cYTr5dNi3ubmhojIw3ldhJyyFXK2zo6qAq
         sTAFOS0TG9405PqRz0U8e8c3Ue5tXjWyoIk9IVqOQrDWt4e147V5JjOMZK+EH+1rmqdL
         Zd9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383916; x=1796988716;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
        b=WUrvm44dM47Rvn+aEgUTaoy8VTbqdshhbZnBE5pviHaADf03T/89Yobv3ZGyeGQIHR
         MZGMMI1YOVVKO3x3aGYABOBwN1usXVrwvDYyTYO8+klM3LELxYkIdvCiZX9IZ43SnWlX
         sU/xiMAJpAdxXe+WoWycom79/aYGbiRhZnX9iLMbuJlzIMacPGokaXdXUqj8YBZUc3D0
         SaeVGdfaqkH4yx+1EAcLxOyUNLngaNaEu8pAKu63+NO7xKOZOI/b3yZgPDpqbGQDcTbS
         oa329RWTjGiX9HLK+5Fte8MLXYJ9Ew3yZ+DCaEUpgH3/XVi/8S3B3HfwAN7kTZb9q6S3
         t8AQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEqgM4LCOzl7IIHSlidxT2HmolSBgnR4z13MaSd3CcfKDnt4XZ40pN1OdYrnIAja0qPLR/wd92V332z@alsa-project.org
X-Gm-Message-State: APuU4Z8axJxbjO1dp92LG3hPa8YY0L2UuRzZsT8upF7vfBt93QUXIklS
	6JGv3NgyFNY8cakzjLzFFv47/tk+v6iyLxJwWNTOAV7ayiVig7M07Lw+R/EZu4pmucQRiW3Uivz
	oYKWDHTZW4VXtKdtvwO7Ut+trzi5Vw48aOjZFSDJ0zrWzaViP74OZirwj9Sm7N5cmhA==
X-Gm-Gg: AZFdTZcKdjqM7k7FjxzveukzWyVcchhIydD6T+h5x4VLnxma+Q0++o9mKnW/8LCbyEf
	q/4YnqqLJWlEwIcd6TcK+yNyWlajMDl0WVZ7dvYGdBqx64vg1sD/o5WBLJj2zXhMkc523pYeH0X
	E4yfNWzWLohc2LVyzJY62cPY7D4V1dGQLa0b4S1KWZf3EtcwRsaOyMaldF9YJY/3MwRMo+tXzRn
	q3c92aBNJSeUpoYZPZ+h9lGfEDsXmJfcd2/d3pCL952XPlNWnIwXmyLYlxxGnVh9paxWVRXnWW8
	QtO6n9OvZ5ZYfSX4JQD0clXICIiE93JNfFBYVfGk04qwiSMi+AiW+SfodyA5C5b5Oz/K/LWNZqT
	tCOyVrOUcELLUx/bM5o2E4futxqVqT9B9WQ2EjjqF9uI5a7YZM9N2PGGW7n3Hxkz9
X-Received: by 2002:a05:6102:3f13:b0:7d9:19e4:3878 with SMTP id
 ada2fe7eead31-7daec7e29cemr1190664137.20.1796383915989;
        Fri, 04 Dec 2026 03:31:55 -0800 (PST)
X-Received: by 2002:a05:6102:3f13:b0:7d9:19e4:3878 with SMTP id
 ada2fe7eead31-7daec7e29cemr1190628137.20.1796383915552;
        Fri, 04 Dec 2026 03:31:55 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:54 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v5 22/24] arm64: dts: qcom: glymur-crd: add WSA speaker
 protection VI feedback
Date: Fri,  4 Dec 2026 11:30:58 +0000
Message-ID: <20261204113101.1141644-23-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Cpsq4X4D c=1 sm=1 tr=0 ts=6b12a4ac cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=Iq1yyRatR_DTk_j4oukA:9 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX6UMog46Ka0af
 rNVgLxAaOcrB5uV2VXZUj0vAKOLW8mQHu70cMkV7Yu0miEDkfgphux87wwRGlb71rGZwbtWV5aY
 fU6A56/9a3KzKDmVjCOHx24TYOvvCpI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX1h6oe95lDT8o
 z7zbVJTzu1PPYydQEiKMlwWi8hSykId84mSVhTT6u6f7vsCbTnM5YVhH5tvgnPYVbMsiPlxBDxI
 bzByoOCX2RU6XDpTRjflCXjW6PI6PwRYqMAZ/0vUJfQ5kE1rQxbIoepwHsu6AKxgKdedEyV+wGA
 JEBkXvI+aw2yF7GDth+zKQ680bUGZ2rLJCQJFV9Cha/pdntHyPGBaiOdwKmq/d7meEYZB2BjdB5
 VhvKgdOaTqqJJQqTb0dyrSYCev5A+AtaO9xRLuypX9LRXRRFJwr+7ih3go9oguhmPVSRB2luRTr
 ITFXlYQg/QxncS5CF0aST1LBXGU+szdoAd4h/fyN7bvyFy6PmFpaZCjz4QEjzIxLBoXO4teIojn
 xDJuxv9AjuxaPD6rGB4vC/GLv6ZoCEKG9p+UfnVYZD6LELG1rNCE+B9bQFrufA4dEzyNVP7JZ+U
 7zd08i/u9twaErf1msQ==
X-Proofpoint-GUID: tn3U8rNXB4BgVdyfvx_XcJGKYLm-5DFP
X-Proofpoint-ORIG-GUID: tn3U8rNXB4BgVdyfvx_XcJGKYLm-5DFP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 spamscore=0 phishscore=0
 malwarescore=0 adultscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: GRFPLEU5YMHLM6QMPVO5RQFZIWUMINJ2
X-Message-ID-Hash: GRFPLEU5YMHLM6QMPVO5RQFZIWUMINJ2
X-Mailman-Approved-At: Fri, 04 Dec 2026 19:40:29 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/GRFPLEU5YMHLM6QMPVO5RQFZIWUMINJ2/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

Add the V/I sense DAIs of the four WSA8845 speakers, the SoundWire VI
ports and the WSA macro VI capture DAIs to the WSA Playback link, for
speaker protection. The speakers now expose two DAIs, so give them a
'#sound-dai-cells' of 1 and address the playback DAI explicitly.

The playback-side WSA SPKR codec DAIs sit next to the speaker-
protection VI capture-side DAIs on both WSA (left) and WSA2 (right)
buses on the same WSA Playback link. One MM1 playback open brings up
both chains via the machine driver's multi_direction_codecs flag; the
SP<->SP_VI control link in the topology handles the DSP-side pairing.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index 58158b51fe29..93bee2a97e54 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -257,10 +257,16 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&left_woofer>, <&left_tweeter>,
+				sound-dai = <&left_woofer 0>, <&left_tweeter 0>,
 					    <&swr0 0>, <&lpass_wsamacro 0>,
-					    <&right_woofer>, <&right_tweeter>,
-					    <&swr3 0>, <&lpass_wsa2macro 0>;
+					    <&left_woofer 1>, <&left_tweeter 1>,
+					    <&swr0 12>, <&swr0 13>,
+					    <&lpass_wsamacro 2>,
+					    <&right_woofer 0>, <&right_tweeter 0>,
+					    <&swr3 0>, <&lpass_wsa2macro 0>,
+					    <&right_woofer 1>, <&right_tweeter 1>,
+					    <&swr3 12>, <&swr3 13>,
+					    <&lpass_wsa2macro 2>;
 			};
 
 			platform {
@@ -923,7 +929,7 @@ left_woofer: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "WooferLeft";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -935,7 +941,7 @@ left_tweeter: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "TweeterLeft";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -951,7 +957,7 @@ right_woofer: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "WooferRight";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -963,7 +969,7 @@ right_tweeter: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "TweeterRight";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
-- 
2.53.0

