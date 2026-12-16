Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C26606A31D
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=IP07DKGv;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DrEf9FBd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DtV6zVkY
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id BDA5060282;
	Wed, 16 Dec 2026 18:05:20 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz BDA5060282
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797440730;
	bh=T3EbIu2I4ZShcBbpuNz5WKZd9AZZfVspM3TOEMai4Y4=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=IP07DKGvXVu2V+er1DXdar4qxh++DJ1V6ymQuB6fPECE8av4vMv5dz0wcNONupT3n
	 LrqARzNi9ISl9HzdSDUhKi0w/bmZM4eJXS/r3AeYh6t82GIzFclYPKxsRAMIWNY2u2
	 ThZAzy60igU05WUif/iQKjacJbqDgIakp3NdhKBk=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C07EEF80766; Wed, 16 Dec 2026 18:02:40 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id C0540F896E8;
	Wed, 16 Dec 2026 18:02:39 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 86F67F8058C; Wed, 16 Dec 2026 09:03:51 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797408230;
	b=CUz9nSQ31yB+r9lj7vBtKLf4xZ+58d17b1+JOv7V5hlCH/DHwhsBXaEItyV8++4gh+p6
	 VydojwEvkrUeohs8gzzAYidNfcDA9tXiQ0NUmd1sViDG1lx9FotCnyKzMmI0exSNenlt4
	 V4VySzKQAv6UDWTOoqjHh8GPZ4bC4MJibith1RQy6/IT+xbnk1OXYKV2YhuiB2juDjd9Z
	 b+t4F+u8GfWRtFPGBVny0Z84kaTO5UHrA1T+RFmLVBQMY0Qm80SS72V52fEoLS3KAfWQE
	 fvDvC8IE/d8/QZuxXee1hOh8nS1EHlV09XH7U+MUnI8RFUNf44rHPxWJcXfPsZvzpSQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797408230;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=T3EbIu2I4ZShcBbpuNz5WKZd9AZZfVspM3TOEMai4Y4=;
	b=EOSpLeWl5E8x79NDGZvI9GeLF2WKw+kLcC49F4bT+dxFBZjHyqNVVYpT1k/9JVEKYKes
	 n+mJrA+5seRNAH8ccJ7w9mrYRnziowi4pK7MC9sgPX0O48AjmbHepYhSUxmcXyOcwtMb/
	 703YYs+pkF7q48C16GUN5PSMUgMSCLg7tqv1VaMepmx8AHpK+5OxN3KPsi7Or/De5jUGq
	 NL4FtPJUE2hxt8ypRf3f8vuR0qOJooxUldZLveVePXJW1xZ4gaUSnO6c3AS4T035NDc2j
	 nOflwwG1Jhn4ddafYrq//mSIc6avvlAp3u9KMWe83B1sEY8yq1myNUlTu2m3wP4bS2A==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=DrEf9FBd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=DtV6zVkY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id DC2E6F8001F
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 09:03:46 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz DC2E6F8001F
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=DrEf9FBd;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=DtV6zVkY
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG7wZXA2956201
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:03:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=X1P6HZ09FT80ujfiKjnAHNyL2HZ2zAzbHhf
	+HE64PsE=; b=DrEf9FBdyUVAVjNpy2XqeLrIuAzovyuyYFi/N8jPHu26pq2bahc
	7zWkXsQpAsHKtT759fr+gzTsTkTdaLKmmwPM3RajDrR3N80Iykmf7xAJwdEicK9+
	lFHmIs8M5aPkHBhqNVXqtjgW+M7WboOXlA73tH4pw+DhCp8gjP5mW/4AIL/jrgDo
	js0nkrPVZE+BzCGP9Ab82F3UPbSYz0qA2vzIzynHnnUOpUtIQZBP9TBtkGAF20z+
	JwLFJv83ECRq6tuHwSS241d2yZl2WZytJJgETdDlNqjE9yiLK1S1SFAEwz9yZTt5
	4bpSjZMjhIQjRH09IBCfhO2sBDCCwfJkYTw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com
 [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs1bqs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:03:44 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id
 a1e0cc1a2514c-9a181365765so204656241.1
        for <alsa-devel@alsa-project.org>;
 Wed, 16 Dec 2026 00:03:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408224; x=1798013024;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X1P6HZ09FT80ujfiKjnAHNyL2HZ2zAzbHhf+HE64PsE=;
        b=DtV6zVkYxUu+4uRg0fhZ5bWVy69UDQ8t9ir0OmqzK5j9Dc62MSL02lZ83/ZajqUJHX
         ech62oahpchwi3Di+FA5m+Tp/N3mi0Xe8do3OIiqp2YMl+ib9G3p4WCkxSbtuXb8aOCV
         hEX21FGdhngdj7tg7bRqtB4G8pqzANpnMM0tzd7u9PGW2+ax3P0bSWILbwCECvVKUhqR
         SMsqYUo0scReSefYCx7cxxfgFEi2yoLl/wkBA+XbUkM64OKbAOUBYTU6MZoYfexpDERO
         dnhUX1EIDTyL1wjsNv1chybLXxdbH/yMH3pyXXosdQL/3TzjX5ZUumxymQEVYiCYOyIi
         PKkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408224; x=1798013024;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X1P6HZ09FT80ujfiKjnAHNyL2HZ2zAzbHhf+HE64PsE=;
        b=lU5SNNkwB5oaKjEaKJv+LlT8kWcL38TWw6bPXqHLsQbA/vqdWYODoc2QqvU7H5T8bO
         rGM6iCLKqck7soezbTOnyB0Zaf9HhRXmveSH2XjkCpdqinV1w4ThJMEnKsXbhMgDnVth
         AOfHhk5HXGHKng3c5mAM85FQtEX5zP1zJybZjWffmIlGI/grDxShI+kGc/k6Ulx3i3Zw
         N+K1RXWCAbnSw/9AjfJPARyWz81Mj1Vpu2f7BdKECt12C6ZY0i2XSH0bgE/wuGyrU8IA
         gs/A8q5XkEJN22cIjYFccsYBQrIZnTY6yRdDOPRMQ9wgpddlmeiPnN4og5Ix6sEse+rO
         p6wA==
X-Forwarded-Encrypted: i=1;
 AL+hErEPkcUKdlfiu082m2apQYB1km1cZ1DC+PfQzdRZMO+r+FKZKgrEE5iXBhy6QiykpbSJfOXIevGr2zxq@alsa-project.org
X-Gm-Message-State: AB4q+uHggvnCuNGRzH/8LnPFlKMYZcXT0K80TFRZtn3txzsBhRvvdcpx
	lyEtevWSsqxSHUWiwMRW8X8glrB9PqknC9im51vuXHotgjZZHW2QN4//R75FGTI9mL9bwJDVfvV
	0/i10jgj1dznyFTVvW44U2iC4ECFpZUya5n7NHaMIFEXQAR5XBbdNX0c5d7VCbCebdw==
X-Gm-Gg: AZFdTZcv5V98I5pqugPgV59UwfWv+X7V0rGDEeffjAXG1OLdaL+0laze66SLMU784vA
	1grl3vFuqVw7aY4hImB9ysRX9JB4Jme3Q6XhyVKRZEfTjBe0OzRTRY0LUvx7c60OpvjtUuUGAMa
	QspoYaIjP+cxHAk+h66wanqCwSUFuRVo7xjPMvf+k2gSDSTFKIDziw4orzT6jmptTOIUQs8Mdud
	gvme2c7eAAJh3JsIiiWUjWqNJ8dON5z+9oIq28TOHT5Ieys1iev2hXzTW/afEN2ny3w+i0VjNrf
	N/LfjS91khl19rum2rUyQWTNh7azSyjlyLB7lHkTgshMrhhQK1NpuVPJax7cY8pozffRE7M006q
	Cb8iTllnlZ06P2ayfmW3JuHVtPsHk5UqqKPSB+SKNM85Mfa8NhonUfadTcAUguAI0Z8gL0WzfJS
	w=
X-Received: by 2002:a05:6102:f90:b0:7db:bbe5:8eca with SMTP id
 ada2fe7eead31-7dbd035c3dcmr943473137.22.1797408223883;
        Wed, 16 Dec 2026 00:03:43 -0800 (PST)
X-Received: by 2002:a05:6102:f90:b0:7db:bbe5:8eca with SMTP id
 ada2fe7eead31-7dbd035c3dcmr943452137.22.1797408223295;
        Wed, 16 Dec 2026 00:03:43 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:42 -0800 (PST)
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
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 00/25] ASoC: qcom: AudioReach Active speaker protection for
 WSA88xx
Date: Wed, 16 Dec 2026 08:02:58 +0000
Message-ID: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b2245e0 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=NEAV23lmAAAA:8
 a=Q_n7VBErV7IiwWCwvmIA:9 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: W9fSLRjnxffiw1kfOs5ozPCR3FwZhxlD
X-Proofpoint-GUID: W9fSLRjnxffiw1kfOs5ozPCR3FwZhxlD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX/v/RjVTO9JF8
 CM/qvx7rK3u0J7uBUuE4LwY/2eVEuogQTfZZa+5d6OvuvPHpcDRivLpMaTcJhTp0tpChwoDLwK5
 6Mp4nMS7sP9qV3snBvdNXwfnujsI7Tk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXxX8jP8FKo2mo
 g0nmbj2XAfNgCSAyt1fntchDa8KJql/EMgHTSzgC69+Izrr/LtotK5ENQZ6Qj9UYP63ILB723P5
 1kMnenAcfZ8iagsC2mSqx5vEAyzPBfeEQ+/ZZ+DkHlWnf+mSL8VRI9DEtRF1RTJjdAgQryY+cYS
 agKODxOJT7n7GrKk7BCnN/cKx1KT3CWh059Xjub3MA5J7XpUa7wilvVCxfJIjjqEI0neaXFQgzc
 KpaG3I/18WHuSW0IHchNWoaybJe0K0RTZppW5bZGNXp9hjEWVel7+8RzJL2fLQaxar83VgvsmHy
 bBvbgd6oWTRfzuo/KPCRKxa12PYdBeV4QS8zORckyRqqGWhpDuhb6CbSoqABA5kuWwSKDNbRZxU
 RKe473qcViy7dFKkdliu+syjNxBImml4YFY7ZNPP0djS4GjmPR3OWfla4zPZFgdZ6+eiJv/XaOB
 RrMKXfetsWuW7PJPW+g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 6EFJ2UODGHYCJ6E2LYY5BRTT7D6SH46N
X-Message-ID-Hash: 6EFJ2UODGHYCJ6E2LYY5BRTT7D6SH46N
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:02:16 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/6EFJ2UODGHYCJ6E2LYY5BRTT7D6SH46N/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

This series adds DSP Active speaker protection (SP) for WSA88xx speakers on
Qualcomm AudioReach platforms. It was tested on the Lenovo ThinkPad T14s
Gen 6 (2x WSA8845), T14s Gen 7 (2x WSA8845) and Glymur CRD (4x WSA8845).

Speaker protection needs the amplifiers' V/I sense capture running
whenever the speakers play. Rather than a separate capture link that
userspace has to keep open, the VI codec DAIs sit on the WSA Playback BE
link, using a new multi_direction codec-codec link flag that makes the
core run .hw_params/.hw_free and stream events for codec DAIs of the
other direction. The V/I data never reaches userspace: the capture codec
DAIs power up their SoundWire capture ports and feed the DSP through a
codec-to-codec control link in the topology (the SP_VI module). The
per-direction SoundWire stream runtime needed to configure those capture
ports is added by the qcom sdw patch.

 - ASoC core: bump the default ch_map cap to 18 (the WSA Playback link
   on glymur-crd has 18 codec DAIs), and add the multi_direction_codecs
   link flag (documented).
 - qcom sdw: per-direction stream runtimes on such links.
 - wsa883x/wsa884x: VI sense capture DAI, die temperature as a thermal
   zone, #sound-dai-cells = 1.
 - AudioReach: control links, VI calibration run with per-speaker
   events, R0/T0 cache and restore in normal mode, static cfg blobs,
   mixer controls for status/R0T0/live T0/calibration state, and a
   "Speaker Protection Calibrate" trigger to arm a run.
 - x1e80100: VI feedback on the WSA Playback link, speaker thermal
   zones.
 - DT: VI feedback for glymur-crd, mahua-t14s (Gen 7) and x1e78100-t14s
   (Gen 6).

A topology with the SP and SP_VI modules is needed to use it.

My wip trees (kernel, topology, ucm):

https://github.com/Srinivas-Kandagatla/linux/tree/glymur
https://github.com/Srinivas-Kandagatla/audioreach-topology/tree/glymur
https://github.com/Srinivas-Kandagatla/alsa-ucm-conf/tree/glymur

Changes in v6:
 - new patch: ASoC: dt-bindings: qcom,wsa883x: allow one sound DAI cell,
   matching the wsa8840 binding change so wsa883x nodes can also
   reference the VI capture DAI.
 - patch 14 (calibration trigger): roll calibration back if a later
   send/enable fails after the VI run was armed, so the op-mode does
   not get stuck in Calibration until the 60 s watchdog fires.
 - patch 15 (R0/T0 in normal mode): drop unused lock/snapshot bits
   left over after v5.
 - patch 16 (static cfg blobs): send the static config before runtime
   params so the DSP sees its base configuration first; cap the raw
   SP cfg fallback at the words actually allocated (KASAN over-read
   when param_size was not a multiple of 4).
 - patch 17 (mixer controls): make the SP op-mode kcontrol strictly
   read-only in the ALSA interface (READ|VOLATILE, no put) instead of
   exposing a writable control that returns -EACCES; reject
   hdr->type mismatches in audioreach_control_load() before casting
   kc->private_value to soc_mixer_control/soc_enum.
 - patch 19 (live T0 readback): only overwrite T0 slots that have a
   registered thermal zone at calibration-complete time, so slots
   without a zone keep whatever userspace last wrote through the
   R0/T0 control.
 - patch 20 (cal state control): give "Speaker Protection Calibration
   State" its own info callback reporting the vi_calibration_state
   enum bounds rather than reusing the Q6 R0/T0 info.

Changes in v5 (addresses sashiko-bot feedback on v4):
 - patch 06: wsa884x_vi_hw_params always calls sdw_stream_add_slave,
   with num_ports=0 when VISENSE is not enabled, so the master always
   gets a VI slave entry for the stream.
 - patch 08: suppress the duplicate hwmon device from
   thermal_tripless_zone_device_register() with a no_hwmon
   thermal_zone_params, and gate wsa884x_get_temp() on hw_init under
   sp_lock (dropping the redundant check in wsa884x_tz_get_temp).
 - patch 13: tighten sp_operation_mode + watchdog ordering: watchdog
   also disarms the VI result, finish cancels the delayed work before
   writing the mode, and an exported audioreach_sp_shutdown() lets
   q6apm's module unload path release the watchdog work.
 - patch 14: snapshot sp_vi_r0t0_cfg into a local before
   q6apm_send_cmd_sync() so the mutex is dropped across the DSP call;
   pass sp_operation_mode through as an argument from the caller.
 - patch 18: audioreach_get_sp_vi_t0() returns -EAGAIN if any
   registered zone is unreadable, and the event handler only caches
   R0/T0 when the whole run succeeded, so a cold-boot zone failure
   cannot land a bogus T0.
 - patch 19: event handler guards against zero-length payloads and
   zeros last_state alongside r0_cali_q24 on first event; abort
   finishes calibration first before taking the mutex, and the
   duplicate finish call is removed.
 - patch 21: x1e80100_snd_init() registers the speaker thermal zones
   only after qcom_snd_wcd_jack_setup() succeeds.
 - Build-tested the three affected modules.

Changes in v4:
 - patch 10: VI calibration event now scans every speaker, caches R0
   per channel and records the terminal states so patches 13/18/19
   can expose status/R0T0 cleanly.
 - patches 13, 18, 19: new controls and triggers for calibration
   state, live T0 readback and arming a run.
 - DT patches 22-24: carry Reviewed-by from Abel Vesa.
 - Rebased onto next-20261201.

Changes in v3:
 - patch 01: replace the devm "always allocate default ch_maps"
   rework with a simple bump of MAX_DEFAULT_CH_MAP_SIZE from 12 to
   18, per Morimoto-san's suggestion.
 - patch 02: expand commit message to explain that V/I feedback
   never reaches userspace.

Ravi Hothi (11):
  ASoC: dt-bindings: qcom,wsa8840: allow one sound DAI cell
  ASoC: codecs: wsa884x: add VI sense capture DAI
  ASoC: codecs: wsa883x: add VI sense capture DAI
  ASoC: qcom: audioreach: run VI module in calibration mode with
    per-speaker events
  ASoC: qcom: q6apm-dai: add S32_LE format support
  ASoC: qcom: audioreach: cache VI calibration results per speaker
  ASoC: qcom: audioreach: add speaker protection calibration trigger
    infrastructure
  ASoC: qcom: audioreach: send cached R0/T0 to the VI module in normal
    mode
  ASoC: qcom: audioreach: send static cfg blobs to speaker protection
    modules
  ASoC: qcom: audioreach: add speaker protection mixer controls
  arm64: dts: qcom: glymur-crd: add WSA speaker protection VI feedback

Srinivas Kandagatla (14):
  ASoC: soc-core: bump MAX_DEFAULT_CH_MAP_SIZE to 18
  ASoC: soc-pcm: add multi_direction_codecs link flag
  ASoC: soc-dai: export snd_soc_dai_stream_valid
  ASoC: qcom: sdw: add per-direction stream runtimes for multi_direction
    links
  ASoC: dt-bindings: qcom,wsa883x: allow one sound DAI cell
  ASoC: codecs: wsa884x: register the die temperature as a thermal zone
  ASoC: qcom: audioreach: add control link support to graphs
  ASoC: qcom: audioreach: pin SPEAKER_PROTECTION_VI media format
  ASoC: qcom: audioreach: add live speaker temperature (T0) readback
  ASoC: qcom: audioreach: add speaker protection calibration state
    control
  ASoC: qcom: x1e80100: carry WSA VI feedback on the WSA Playback BE
    link
  ASoC: qcom: x1e80100: register WSA speaker thermal zones for speaker
    protection
  arm64: dts: qcom: mahua-t14s: add WSA speaker protection VI feedback
  arm64: dts: qcom: x1e78100-t14s: add WSA speaker protection VI
    feedback

 .../bindings/sound/qcom,wsa883x.yaml          |   5 +-
 .../bindings/sound/qcom,wsa8840.yaml          |   5 +-
 Documentation/sound/soc/index.rst             |   1 +
 .../sound/soc/multi-direction-codecs.rst      | 156 +++
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi      |  20 +-
 .../mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   |  11 +-
 .../qcom/x1e78100-lenovo-thinkpad-t14s.dtsi   |  10 +-
 include/sound/soc.h                           |   8 +
 include/uapi/sound/snd_ar_tokens.h            |  13 +
 sound/soc/codecs/wsa883x.c                    |  80 +-
 sound/soc/codecs/wsa884x.c                    | 168 +++-
 sound/soc/qcom/qdsp6/audioreach.c             | 913 +++++++++++++++++-
 sound/soc/qcom/qdsp6/audioreach.h             | 108 +++
 sound/soc/qcom/qdsp6/q6apm-dai.c              |  16 +-
 sound/soc/qcom/qdsp6/q6apm.c                  |  50 +-
 sound/soc/qcom/qdsp6/q6apm.h                  |   1 +
 sound/soc/qcom/qdsp6/topology.c               | 343 +++++++
 sound/soc/qcom/sdw.c                          | 272 ++++--
 sound/soc/qcom/sdw.h                          |   1 -
 sound/soc/qcom/x1e80100.c                     | 100 ++
 sound/soc/soc-core.c                          |  20 +-
 sound/soc/soc-dai.c                           |   1 +
 sound/soc/soc-dapm.c                          |  25 +
 sound/soc/soc-internal.h                      |   6 +
 sound/soc/soc-pcm.c                           | 148 ++-
 25 files changed, 2317 insertions(+), 164 deletions(-)
 create mode 100644 Documentation/sound/soc/multi-direction-codecs.rst


base-commit: 6acc849bd56d47d079a88f59356c55ee317e8e08
--
2.53.0

