Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670C8606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=VEu7N/ni;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ED/+ciXc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RFffMMp0
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id B26C96057F;
	Wed,  2 Dec 2026 11:55:20 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz B26C96057F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208930;
	bh=GMAUugAAvRDHmp8vouPZDrl+O0+1Y0BDCPJJqOoQ5Fg=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=VEu7N/nitOYLZGCAVIHObQCQn7qHzPmsJumhWt3xxesbDPPWQ24acwuS5qAs2BM0p
	 YERqe9JhMeW7rh3UWqrpjk4XdAZmT38jazlrziX6wQBZWOHc0ZZTHZ2B2I6GtAZFo+
	 78SpbrS3HI2Z5K/TPrPfRPdAA0TvS0WPJoAmjfwE=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 759E6F89C5B; Wed,  2 Dec 2026 11:39:29 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 93C98F89C77;
	Wed,  2 Dec 2026 11:39:28 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 18500F80589; Tue,  1 Dec 2026 13:48:15 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796129292;
	b=j3NT3VMmfJIDCyPkq3j6lLEHxgC3pHH459dAhpxefr8rkDf2SitBsEVEMcSkoMmUUN4o
	 aMFkva5OyYGiBdAMtJW86h0kb3XgRKv+pPPTjE24Q3HL4SEy+amB9VdomS8x3HtB1zbpk
	 qTqy/qjLvyZ41P2qSh4Hq1b2xEtJjZwdudC1npw9cNNh5DNIQ1rxOyTsKrQNHtsmtbU6C
	 xM7GBOMV+oYexQPRBkqGG14JzBl5ADylvJTg+KWsN5AF0CiqQaMljVlPRNHafzxptWLdo
	 w75rZatu9Q63ZNOnNp8dc3Pmo9HoghJeNZAahdxIEcZuf66/7ilYD4Q9X/jp2TzBzvg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796129292;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=GMAUugAAvRDHmp8vouPZDrl+O0+1Y0BDCPJJqOoQ5Fg=;
	b=YNUaUKpUBDSvmozomu+esj+MXHHwhUse2JHjGB/NQBb1EigUI8PmBMguenzftxp6+cIM
	 PSWnputA647CB+uDkIR0IP4sxhDBQPqV34vFDfxfbz8YlFJtkutyx7adPIiIDSkdlhDgv
	 o+/kVtVz8eWd39N5R7As5j7C/LyW+aa7Te1BQx/GJRBthbs79/D2SDmWNdkxyZ0BYGPDo
	 Ym7D6IsVKtkWa9jQUzO2zHP03p8qFSGcQ0g3gy6DJhSgdxQbgbmkoOv/XfdCWma9Pcjfw
	 ntVjA4ESx4ZePDyIgw/I2WSNYq0BuNBNoRA7+wmoPFTQDesWz8LLlLs3Y+fY1Z/7cBw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b="ED/+ciXc";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=RFffMMp0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id DFDFFF8049C
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 13:48:10 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz DFDFFF8049C
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=ED/+ciXc;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=RFffMMp0
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1AQACE455633
	for <alsa-devel@alsa-project.org>; Tue, 1 Dec 2026 12:48:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=e9DYfkbw9jLf+NiHDZWyZLU1Ios9K1ANMM2
	a+ikWZ98=; b=ED/+ciXcPCh3Vu6R3aUyt41399Mzai2GrBKP/84v9Fk6JJbZrRe
	qIpPQ4XAf5m6ssIv3GyM4A+R+KXJe3cYnVNpZqBHRXbv5Y/ROMUmGwIS8yX+UDet
	wPRNCHYRse7AOnjcXtYCu/jcxUz8bkWvsl1VOt/zR6rMzPKS1tzQxDEyxO6tXPoE
	NH0GoSxgoOSmB4GzXeZyr47thRVu+pszpOSQSXOWW56Tb79SpAxZiHk0FJjOcP6Q
	EkAkD2O07IFn9KlAPosIpIHWlPwGLhEhsh9Wm2roMF8IvEvJfRGrgaC2/QAhfk6J
	yRyBdCRrGbQKOJ4zm7rJdE2Kwrun+ZfL3qg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth1ump-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Tue, 01 Dec 2026 12:48:07 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94961ed97d6so1929234385a.1
        for <alsa-devel@alsa-project.org>;
 Tue, 01 Dec 2026 04:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129286; x=1796734086;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e9DYfkbw9jLf+NiHDZWyZLU1Ios9K1ANMM2a+ikWZ98=;
        b=RFffMMp0YYFJvqraDNyYrU+ZUyce/NqhxLYxkY6AiyKxCrjxnKdRTbPkYSBaqk3kuc
         UOSHamOrOFMdfZgbTlVZ+Y77XLY9+sWrzbrKzyZ0+EMS0UXs6qAsXrDdzI2CIZFFS+Oy
         MbzI436rDVxJkz3N0OUNM4RiiDFkzvfrrHL413IiByb1ImfkOmEOzCV2WffWwDPpUnAQ
         feJj4taD1Rq81C9gd1MKgzc84BYjQI99Q8hul/U0vYXNyfn0b1q04ESH4kEmJh4nuSx/
         CQk/JN9YHg6iOFIDuMxr1o7V8gNly6PcYnGqQS9mPj9bCtFvuL2NjbmCfwHGX18MzUQp
         SDJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129286; x=1796734086;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e9DYfkbw9jLf+NiHDZWyZLU1Ios9K1ANMM2a+ikWZ98=;
        b=oG2tW65zJ9K78hRgsUC7OOB29fZm6OU3VcJscC/24yqwZA5+k/cpikjMD2G5VUtjOe
         3+iNTRzgcgXQwUeg2DfMeSMlVwG6a5TmQRxCLGacpvTOPi+oPC3RkvnB3mmlCLKkVo19
         XfruwxK1DfzuwDQZlc0n2wbI8yt0Pcl5+YM5VsUuhiGBgRd243mjKLCUeyjDStBrujDk
         pyyCk/9icAOyzMC2EqJZSNCNS93+a5ijFhOfoQ3H9rIjzhoY/nUtH+tCLeQxxOXdEmiP
         aNM98It8dNJcqxviOxXS1dvr5wXRmIixp6GjOXtTDxqZlJYbGEw91xOhS8XZF6Cb3F4T
         HuXA==
X-Forwarded-Encrypted: i=1;
 AL+hErHb5ZVy1XQWzTMciRVDtc5NBXqnJLQ0MyA3CQkKCcQ2Rv4K5JFJEGEgF8mE2LEScGPQw8riUyFjRXNg@alsa-project.org
X-Gm-Message-State: APuU4Z/QLqQ0k49+q1J8ZAgK/JQW8qXVPSwkzwZyZOUADV+Vgy8Xh6sW
	5qNa7fJ0WzXALTknMRj7AcoiiMv2Q4hHARquebqdDeuygkSjkpXQWxY9D4w6eTtgYSR40Y7TBRx
	3Nq9GW7ktmrY+qHx/5e/NpRJLw0mAAPY9eQKRFIGIqfHRVfsVJrzop2ZMjNXB1FRKqg==
X-Gm-Gg: AZFdTZcctDh4Q3JEa+QIyNqikxUomrjDzLWTKMG+PiJhfyrx2/8hPrPZXYwvjdDcXDC
	btuWwXYG03NhcLXOdB+ugH8Zp6UGbK99FQrURbLHlVYbvuoldgxoIQ0029HVn0G8mx9HxwFpZRD
	a0i5hx5u9+FBCElNwCLNYu8TH55e2dBNf4mH2BqWr3CjgqrbHXpNJ+y/fQRG/gtuaFLKCfbUxCg
	9483ma+yxra0lshUgvRMbOLqzeeNeO+9xVXiwk9wj5tb9xxaJLIdoZUo+CxLjZKc+Sdnqu0geDR
	fXt8/TidLKFEJQJ21Flz0SfdEna3BW8ZqXNrw6RFOnf8cBNDYwO9wTAmOR0v5xdOB7X/mq2cH61
	6R2fh84hZvwTiPDGvHd9Mc9xwBXg9HFjGK0ccuy3kFVpgqdyihGFedudqloG4FuPH
X-Received: by 2002:a05:620a:4085:b0:93c:d209:4ea1 with SMTP id
 af79cd13be357-949b35cf4ccmr5883489685a.24.1796129286324;
        Tue, 01 Dec 2026 04:48:06 -0800 (PST)
X-Received: by 2002:a05:620a:4085:b0:93c:d209:4ea1 with SMTP id
 af79cd13be357-949b35cf4ccmr5883483285a.24.1796129285705;
        Tue, 01 Dec 2026 04:48:05 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:04 -0800 (PST)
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
Subject: [PATCH v4 00/24] ASoC: qcom: AudioReach Active speaker protection for
 WSA88xx
Date: Tue,  1 Dec 2026 12:47:29 +0000
Message-ID: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 4Yr4EpNScxIOpNPHI9DrBgM_MSgmV4lJ
X-Proofpoint-GUID: 4Yr4EpNScxIOpNPHI9DrBgM_MSgmV4lJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX/1qELEsQAAVT
 HU1cDb00ucQU+O+yaY6+TDVkX3ecF4Nnc4arcdysIaI2arNAEp4E8hAwiP5vWjS5oDAZTLb65Cp
 5R10Rlew5QslDFzGRgMReJQdbaTVOpI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX28XgP0NmD1oD
 QkOjLyenctBVYAuc5T1NU0gwP0evNvYJW9AmIFA13EUMzRkJg2MfnqcnbszGDo+B/umg9825Yop
 HeeOm+IGgvoX1hsGAwtTQFFkcpRmxhFu00aRcL7RKbRY4kgm8KV9NBqMcAETC/GpRa0cwbvmkxP
 DnUdGG8XGMoh81YxtskeX63PNp08z741jbS5gLFDcBpFItkxqzJN1bbnDkvIW57YwUbUI9HHW/K
 FOni4jRpnIWJQxBL88Y+ZEXEozFPtnov597bELc7iyksKzXZAeaMDs8kHiPMWfA5raRt16L0Bvj
 SztvgR0hBgD0VJXktNJtVeIi4MfU0oIlVojrYB+xTPAUYIzDYn7qFJKu+akWlm6y7yZIulKwE9B
 CzCFmvZ6Ea0nmqiAWNQaJDwAZrkPdvm2h/ZXHnML88vWymLDgpwhIu8I4I4ZMu0Y7bdp4V7+NAi
 uiH7eIM3q9jlPG8KDzA==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ec207 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=NEAV23lmAAAA:8
 a=olLT7kOCJqeWAwkjLx4A:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010050
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: SVWACCSSG3SXKRKDIKJ65VM7VI55PJPY
X-Message-ID-Hash: SVWACCSSG3SXKRKDIKJ65VM7VI55PJPY
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:36:06 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/SVWACCSSG3SXKRKDIKJ65VM7VI55PJPY/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

This series adds DSP Active speaker protection (SP) for WSA88xx speakers on
Qualcomm AudioReach platforms. It was tested on the Lenovo ThinkPad T14s
Gen 6 (2x WSA8845), T14s Gen 7 (2x WSA8845) and the Glymur CRD (4x WSA8845).

Speaker protection needs the amplifiers' V/I sense capture running
whenever the speakers play. Rather than a separate capture link that
userspace has to keep open, the VI codec DAIs sit on the WSA Playback BE
link, using a new multi_direction codec-codec link flag that makes the core
run .hw_params/.hw_free and stream events for codec DAIs of the other
direction. The V/I data never reaches userspace: the capture codec DAIs
power up their SoundWire capture ports and feed the DSP through a
codec-to-codec control link in the topology (the SP_VI module). The
per-direction SoundWire stream runtime needed to configure those capture
ports is added by the qcom sdw patch.

 - ASoC core: bump the default ch_map cap to 18 (the WSA Playback link
   on glymur-crd has 18 codec DAIs), and add the multi_direction_codecs
   link flag (documented).
 - qcom sdw: per-direction stream runtimes on such links.
 - wsa883x/wsa884x: VI sense capture DAI, die temperature as a thermal
   zone.
 - AudioReach: control links, VI calibration run with per-speaker
   events, R0/T0 cache and restore in normal mode, static cfg blobs,
   mixer controls for status/R0T0/live T0/calibration state, and a
   "Speaker Protection Calibrate" trigger to arm a run.
 - x1e80100: VI feedback on the WSA Playback link, speaker thermal zones.
 - DT: VI feedback for glymur-crd, mahua-t14s (Gen 7) and x1e78100-t14s
   (Gen 6).

A topology with the SP and SP_VI modules is needed to use it.

How it works:
1. The topology puts the speaker protection (SP) module in the playback
   graph and the SP_VI module in a VI feedback graph fed by the WSA VI
   sense ports, joined by a control link.
2. Starting playback on the WSA Playback link also starts the VI sense
   capture (8 kHz, 32-bit, one V/I pair per speaker), so the DSP always
   gets feedback while the speakers play.
3. Calibration, once per device with the speakers cold: userspace writes
   "Speaker Protection Calibrate" and plays silence; the DSP makes its
   own stimulus. The VI module measures each speaker's resistance (R0),
   the driver records the amplifier die temperature (T0) with it, and
   "Speaker Protection Calibration State" reports the result. The mode
   auto-returns to Normal on terminal state or graph abort.
4. Userspace reads R0/T0 from "Speaker Protection R0T0" and saves them,
   e.g. with alsactl store.
5. At boot the saved values are written back (alsactl restore). In
   Normal mode the driver sends R0/T0 to the VI module, and the SP
   module uses the live V/I feedback to keep each speaker within its
   temperature and excursion limits.

Changes in v4:
 - patch 01: pick up Morimoto-san's Acked-by.
 - Rebased onto sound-next; patch 10 adopts the PCM_MAX_NUM_CHANNEL
   rename (c3409cbf70ac).

Changes in v3:
 - patch 01: replace the devm "always allocate default ch_maps" rework
   with a simple bump of MAX_DEFAULT_CH_MAP_SIZE from 12 to 18, per
   Morimoto-san's suggestion that the cap is just a placeholder and
   should be grown when needed. 18 is the exact width needed by the
   glymur-crd WSA Playback link.
 - patch 02: expand commit message to explain that V/I feedback never
   reaches userspace; the capture codec DAIs power up their SoundWire
   ports and feed the DSP via a codec-to-codec control link, and the
   per-direction SoundWire stream runtime is added by the next qcom sdw
   patch (addressing Pierre-Louis' review).
 - patch 08: drop const from wsa884x_tz_ops to match the
   thermal_tripless_zone_device_register() signature on configs where
   it is not const (kernel test robot).
 - patch 18: use div_s64() for the Q6 temperature conversion so the
   module builds on 32-bit arches without __divdi3 (kernel test robot).
 - DT patches 22-24: pick up Abel Vesa's Reviewed-by.
 - Rebased onto next-20261130; no other code changes.
 - there was a discussion with Pierre about introducing new
   multi-directional soundwire stream apis, I will send that framwork
   change as RFC for more discussions, I dont think we should block this
   series for that api to evolve.

Tool use: an LLM coding assistant (Claude Code with Claude Opus) was
used for some of the patches in this series, to debug the bring-up and
to draft the code and commit messages.

My wip trees (kernel, topology, ucm):

https://github.com/Srinivas-Kandagatla/linux/tree/glymur
https://github.com/Srinivas-Kandagatla/audioreach-topology/tree/glymur
https://github.com/Srinivas-Kandagatla/alsa-ucm-conf/tree/glymur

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

Srinivas Kandagatla (13):
  ASoC: soc-core: bump MAX_DEFAULT_CH_MAP_SIZE to 18
  ASoC: soc-pcm: add multi_direction_codecs link flag
  ASoC: soc-dai: export snd_soc_dai_stream_valid
  ASoC: qcom: sdw: add per-direction stream runtimes for multi_direction
    links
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

 .../bindings/sound/qcom,wsa8840.yaml          |   5 +-
 Documentation/sound/soc/index.rst             |   1 +
 .../sound/soc/multi-direction-codecs.rst      | 156 ++++
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi      |  20 +-
 .../mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   |  11 +-
 .../qcom/x1e78100-lenovo-thinkpad-t14s.dtsi   |  18 +-
 include/sound/soc-dapm.h                      |   2 +
 include/sound/soc.h                           |   7 +
 include/uapi/sound/snd_ar_tokens.h            |  13 +
 sound/soc/codecs/wsa883x.c                    |  77 +-
 sound/soc/codecs/wsa884x.c                    | 165 +++-
 sound/soc/qcom/qdsp6/audioreach.c             | 819 +++++++++++++++++-
 sound/soc/qcom/qdsp6/audioreach.h             | 105 +++
 sound/soc/qcom/qdsp6/q6apm-dai.c              |  16 +-
 sound/soc/qcom/qdsp6/q6apm.c                  |  42 +-
 sound/soc/qcom/qdsp6/q6apm.h                  |   1 +
 sound/soc/qcom/qdsp6/topology.c               | 313 +++++++
 sound/soc/qcom/sdw.c                          | 232 +++--
 sound/soc/qcom/x1e80100.c                     | 100 +++
 sound/soc/soc-core.c                          |  20 +-
 sound/soc/soc-dai.c                           |   1 +
 sound/soc/soc-dapm.c                          |  32 +
 sound/soc/soc-pcm.c                           | 136 ++-
 23 files changed, 2150 insertions(+), 142 deletions(-)
 create mode 100644 Documentation/sound/soc/multi-direction-codecs.rst


base-commit: dc9d6bcd9a9d9da8b44ef1f5f4c6ed469ce843ae
-- 
2.53.0

