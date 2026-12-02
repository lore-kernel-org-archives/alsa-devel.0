Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF1C606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=HIZ7ttd/;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQAe0/Tg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mh05DV4R
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 6C0F660879;
	Wed,  2 Dec 2026 12:06:19 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 6C0F660879
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209589;
	bh=r8rV8N+hLVm3TlDPjwnQ5MoE0jh4vfOs4y21s4ineNA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=HIZ7ttd/9hln9dOre+OjG/JBaVVNA7A0XEvCQGnZJk0M6GZAH5MK6FyEvf7iIGaFK
	 8uDfsV58C9EceP0oLiXehPY3p7ccpr7+JDnn7ADTHFi0BcMoYoGjla8jFsP8coV1A4
	 VsZzRB4YzNNqiTvsaiTVccKaiGSP0qwWKW7OSUj4=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 74FA2F8A021; Wed,  2 Dec 2026 11:42:33 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 2E8D1F8065D;
	Wed,  2 Dec 2026 11:42:33 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 066C9F804F3; Wed,  2 Dec 2026 10:31:50 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796203905;
	b=i394KHILKH5Fi/vIdx/CdjZ0/2tdNZZSaTA31ilN18TwoBbBLE2xYpPyDWJM41PLLERp
	 3tGgN1e18L1DMGYcU0ZCSBZspwk5keEGKMqWTtqxOuU/7BybwoSKYwTGvQ9Q9BDUENMjW
	 4RshyHEYYLMukFI3AZ8b+fIw4k5wJincYAnADSH5PuG6oznQ6PkRCrChVIdGhxnR5q6y2
	 k9YzpROiWMXSkFZwO+di4pkxSmh87W4iRtnSpIwrUdkCbaHGNj5+L4t2V/G5slBMd9/um
	 E/wxopbtoEapHEdLryS/RIYgRbj9LqcMVzp0sHvVDY1XqPf65oOk4OG666ndRz7Urbg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796203905;
	h=DKIM-Signature:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:
	 To:From;
	bh=r8rV8N+hLVm3TlDPjwnQ5MoE0jh4vfOs4y21s4ineNA=;
	b=HD/nfi3WtujwocyfkpMiM3KGu7Dj3vbO1o1SLvoNCTpHn4MnzImBjWE4QVrGM4FSIjLt
	 P6yLF7EiSOlaGG46pH1wdEJDY9lIa40oJDrtAiKHoiMO569VDG7xH6PhMHJjsPikLPC2+
	 ZFcqMccsjqAxYh8nZlnVF7nAE+ChUqV4tFrQSpwC8E5AQ9lreK/5kDy2kF9MNTx5O0w59
	 P1GqZSqXQ6GgZRP6dEGMrT0v9qd1lfPH6jH85M69zb8udGWzdqU9go7+h0pn/Aj2PAz8Q
	 d1hE+4FSmlSb9BAOr3bKZxh7OiAzhCxpiAce2XM3q58eVzU4tGOkUwQTBqMQFRsrc4g==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b="QQAe0/Tg";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Mh05DV4R;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 8F6DEF8001F
	for <alsa-devel@alsa-project.org>; Wed,  2 Dec 2026 10:31:44 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 8F6DEF8001F
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=QQAe0/Tg;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Mh05DV4R
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B26p8Am3684751
	for <alsa-devel@alsa-project.org>; Wed, 2 Dec 2026 09:31:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	H7Z1sHQXruMpsH8+2lYlyAhkxqIp8O6t8JlX1H2PMMg=; b=QQAe0/TgvNbZNRH7
	MStMkO0BBY1dHgMV7vAFHQC4jIiJDUW9o3OewKFKP0xHgsIOHVyHc2pZgIG/8HDK
	YfZLZ437iB3JznR6U7Nah2l06esY6GPwi/la8CwyT7frURBw/b3jiDZn8+fc1FXw
	SDfdo/ewuvQ6Aa8fCFSeyCECKWKcb5D49KcgDyb5vOzNTYZN2NC/OGszs41BXCph
	fhBfiicLY/Ivqp4z1oxL1f5QoV1iapNQH2RonSG10wklhmJpDhZAYsK6BhFMtbtW
	ffHREb3MbhMpgevYyQxI7LpIrO5Q8gsXpXmkJvVHvYLoTOWrqMcIjOxiBplfeqNk
	OeHI5Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1aur9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Wed, 02 Dec 2026 09:31:42 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94993a54a73so127652985a.1
        for <alsa-devel@alsa-project.org>;
 Wed, 02 Dec 2026 01:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796203901; x=1796808701;
 darn=alsa-project.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H7Z1sHQXruMpsH8+2lYlyAhkxqIp8O6t8JlX1H2PMMg=;
        b=Mh05DV4Rmbd7+AgwJP81WtoKgBQs7z4ikrgDoQ+xe7aPqbl7Yo5cad0YHpmvpLUspC
         /o7ZN9eMwCfyV2cJN0YO80XQH5YNPjos4wO4HiGsEI+9Unnlu5SWIgXl4AGqiM0nuhCg
         kYrwogiotTAHTkT7j70I+HMFC7xd0SaBvi83q3WBEtKM/uxxvNJVTUfHBBgAlEmu/U3h
         pVlZoYB9rZCGwOiCG1pXNcRtlAIxD9PvCR76WjWl6I79z4C87lrw6XynEVeYQbYfFRSZ
         4+SHIZhENfMDXyGfO7hjtPCYz3o136fDQ74nDl07kSBOr+y7BkC2uSYdZhN1abhhzEVn
         mzfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203901; x=1796808701;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H7Z1sHQXruMpsH8+2lYlyAhkxqIp8O6t8JlX1H2PMMg=;
        b=MulSJi4YRR/QbWARUVuwr5Jhfww1zqKk6GmbUh9usfi2WGtMPABVO2VFt9dmlL5ap5
         RjxxfUPdpTY/1ddrSXx7zkDe13zAZ5zStI+v4/uvfevfOgBeUGCjIlK/XEwc0wmKrKTp
         RqZ4bGlfz6jtJGndg92HEZCul9ex/OziEWALZfzoUiEewWEcxxsMMmwZS69eAVKsGWkm
         ux0H7WMYqBmpzYsl83qv7SLpmbvCbLhNk+7cWM4hSssjeSZa6/DSpWDYRDYZfPKGD9N/
         TS0Kp/AMRGpb33/HyTG9ryRwwxgciEJ5tmXZ/muZyyUj8lOGk8epkTq8tsi9K9VnAS7O
         Xz0g==
X-Forwarded-Encrypted: i=1;
 AL+hErGf2ApCPrkRrYCDzV7aeh2kShCfRVMYn6309Wus3OlC3vHyIbtjEghI/EIglC2lneEhE6fy4aN0d6uu@alsa-project.org
X-Gm-Message-State: APuU4Z/eVGoAUOzkhScSmYXB5nP0I5JCos76hgB/wjh/wDzjReD6qT+z
	luINiV0IKzuD1Gk+E6VYiUJmDa/ySAJKAuuGPnbDV32AV+WQOh35RMZJKqoOkycNG5q0sT7XmtH
	bbViUGOETuUkK57YcUY+wh//ze3np5fXrCxoO2agWkdgShuXVfOyZJtk68nGJdDjaAQ==
X-Gm-Gg: AZFdTZdPhK6LxP1U8iWlMMlzEVC90zK2GLDsOePwb/93W9LKc9CE+Lur5yPQg7jd9oO
	+UBEM5oirVIQLKWyHksgeH9OWbg0AdSATYnpytr5TQO7NVZNkKwrC8OiwVlMdPsrKboIq7qMyIb
	9XSD7GGjI8GJYH8f9WYYwN4jp9LWUIuQ249np9leExTM/NqDagQH+QdApHAx8cIGrrdYcyZRW3O
	lHtamNmvMvR7UoJg9rI2aEM4GJG5IvoOd6BfefB2GVWbspyL90GsYK5p9MqEgP+kGInSLSzKuPY
	ykNkWU4mI1ew2DzRHS5a5Wo0kofvbJKNNektM6OrHw+dxVzyLfwItjSXxMZB84Ny6rvSauIf6XX
	f9e1WTsvGa0Zb2Mj0TXUw5FeCi/PFg47hCisPXfQ6D8XW3UH5HxyRqA+6TTAYoy8+873/2g==
X-Received: by 2002:a05:620a:8f0e:b0:949:95d6:4038 with SMTP id
 af79cd13be357-949bab34d21mr6234450585a.5.1796203901421;
        Wed, 02 Dec 2026 01:31:41 -0800 (PST)
X-Received: by 2002:a05:620a:8f0e:b0:949:95d6:4038 with SMTP id
 af79cd13be357-949bab34d21mr6234444585a.5.1796203900968;
        Wed, 02 Dec 2026 01:31:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c51fcffdcf0sm349959166b.26.2026.12.02.01.31.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:31:40 -0800 (PST)
Message-ID: <4d876f7c-7e66-48e6-ad72-8ad858070560@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:31:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 24/24] arm64: dts: qcom: x1e78100-t14s: add WSA speaker
 protection VI feedback
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Mark Brown <broonie@kernel.org>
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
        Shuah Khan
 <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261201124753.196748-25-srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201124753.196748-25-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: LM12274AnlnRhHDogiFODwwCJ-XUDAum
X-Proofpoint-ORIG-GUID: LM12274AnlnRhHDogiFODwwCJ-XUDAum
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0fe57e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=7ERdoP64vwSu8KGZOMAA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfXwrrfqC29VnsP
 gOl0jaNgsW1daFl/eyVPHBEw5+hx4vX/F2b5UuUuzi/LJMuVfoLNbLhbZlOmvnL5IWl/cmTBqtW
 G43vW2ntdfNUOgXdy5cqR0YZ5eYuvVA7BV4lu6JmdiEcmVp7O15PxZPDwqSKhyNX22rg1AjWGYM
 jTl1nFBBWaKC8Jdu6JlFyHbwhbsKV3MqqUAmvffFgaKqGVie2TgFIfqnhurslDDZSZlx2P8tRjD
 kFRZ/AJcbqTQNg/NZfCLjvZCuISEWzuZdvWK1DGvRkql5vCPRQdxdhY//i2fc0biW+XX/Dod5e4
 vHbGCXmSZVBGmazQOfdmvUHVUTTQIYruYQ2IYbr+qm7cmZ2e/597jhWJ7mzzaxm76P0YzUhwJZJ
 CLl1tkDRMcqhbAtnCZ0MlqlrMstnYMwsve0uatYBzkV+P4lZfWFgXrqc/DsKXMR0iTFyvXwwDqG
 3xqUqSAoX/6vwXzfddw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfX3q2nlYhdla2p
 rAdwW+IUOxp+7Pu7dzLT+5VTrmSkoTWLxiVJ+ylXYYSw+FaXhPbaW0qtfLUIivfU7PICljInlfU
 ROjqga6MfbyDzezfipu9kqYQARF8UUs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020037
X-MailFrom: konrad.dybcio@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: LNC7O77XYBEJKREW2YWJ2E67TNPCYKTO
X-Message-ID-Hash: LNC7O77XYBEJKREW2YWJ2E67TNPCYKTO
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:37:32 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/LNC7O77XYBEJKREW2YWJ2E67TNPCYKTO/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On 12/1/26 1:47 PM, Srinivas Kandagatla wrote:
> Add the V/I sense DAIs of the two WSA8845 speakers, the SoundWire VI
> ports and the WSA macro VI capture DAI to the WSA Playback link, for
> speaker protection. The speakers now expose two DAIs, so give them a
> '#sound-dai-cells' of 1 and address the playback DAI explicitly.
> 
> The VI sense master ports (10 and 11) are picked up from the VISENSE
> slot of the per-speaker qcom,port-mapping, which differs from the
> mahua-t14s Gen 7 layout (12/13).
> 
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---
>  .../qcom/x1e78100-lenovo-thinkpad-t14s.dtsi    | 18 +++++++++++++++---
>  1 file changed, 15 insertions(+), 3 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> index 93c7e3a02041..c5fb20ef9f1c 100644
> --- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> +++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> @@ -477,8 +477,20 @@ cpu {
>  				sound-dai = <&q6apmbedai WSA_CODEC_DMA_RX_0>;
>  			};
>  
> +			/*
> +			 * WSA SPKR playback-side codec DAIs plus the WSA
> +			 * speaker-protection VI capture-side DAIs. One MM1
> +			 * playback open brings up both chains via the
> +			 * machine driver's multi_direction_codecs flag;
> +			 * the SP<->SP_VI control link in the tplg handles
> +			 * the DSP-side pairing.
> +			 */

Other DTs didn't get this comment, so I think we could shed
it from here as well

Konrad
