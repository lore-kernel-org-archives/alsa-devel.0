Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2113606A659
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:08:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=WPSlzxia;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QV1tOT0S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d2TBUgWJ
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id BD6C8608D7;
	Mon, 21 Dec 2026 19:08:33 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz BD6C8608D7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797876523;
	bh=9R60gtYlWaE0lJ5DQ9V52WSCxtZOnM5Z64hrcNztwVI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=WPSlzxiaOYnNQKrq8dEzClaVT6Db/TX7bk3LmOgX6P15bpS/7PTrnZEysx+qoKxNS
	 J2MGI9F5E0jDdNUp3AVAeMJ4kBPwo4T1A3Wyt6w3F+F+HnOGF6rC+/3b0voJwVTFTL
	 gnoIHyr4hVZaPUsIyxL7xTKs8FDxx0YJCnZuMwTM=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 061FEF897C3; Mon, 21 Dec 2026 18:52:49 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 74A48F897CC;
	Mon, 21 Dec 2026 18:52:49 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 19C59F80538; Fri, 18 Dec 2026 10:10:10 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797585006;
	b=N/SVJ7FRiE0TpP/6LpFJGT9vzoLRkMFmjVAT/okzKuyo/i/vvsJcH0lzFWHndNvQCKAa
	 Q2Haz0LZ6IYEAg9eWnYskLvut8xvScrPGDHA981ZyvJEJQbo5npt/3WVyGQvT0goDAevd
	 5EGRliGOgRZAjhHwTxiUYiCUVNsDmwCoD71Xc5yJUHsbeJZ1cmb7zHz6ksJXSq5PSVI2d
	 q45u9M1xKjMP5P5rGqINXrXdy7J9M3A9ex/om/Zca5jS15A1LPLJEZSXd0wC6Tpcb5RnL
	 nIz0qMnE03j/Rq0bxuEJzpdJOlBy4/0Fzuzv3K6A5NvwmieB2Eg+mpDNgfdZBsF+3qg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797585006;
	h=DKIM-Signature:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:
	 To:From;
	bh=9R60gtYlWaE0lJ5DQ9V52WSCxtZOnM5Z64hrcNztwVI=;
	b=jEpjZ2HA74rrmK96SalMVehyxjygAwHStFV3QHtSWFXunryqyHzzALWDRN2rfUYrZd0q
	 jrulP/MAIQ2vHsWORkK+lfNB/1ECfnRXv7P0bkA7r4MjT2OPSDEHuM3TzsqUBjGNR5tVF
	 xdYw6ma6IKU4njoZIylT4MZL3Awn8IyIqhmXDk9Bua9HrGir9Fw8tvzEdidaGViUwp9ao
	 UtyFZSnQXsDbjMClMMGafRowWx4rMnjNBKIsgczQJw+PrrYn/YSBzZap/gHG3PQ9d/z5h
	 FJEO9GiaX/vrceXiZiURLYchnTT9FaTCxoWLJOcyBHemZaUVKE1zO9LxrejPaCWZSOw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=QV1tOT0S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=d2TBUgWJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id F4134F8016D
	for <alsa-devel@alsa-project.org>; Fri, 18 Dec 2026 10:10:04 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz F4134F8016D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=QV1tOT0S;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=d2TBUgWJ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI7Q6uc479389
	for <alsa-devel@alsa-project.org>; Fri, 18 Dec 2026 09:10:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9MV0nD1433ylnLxa5zxY6Mt88scTpQfUwy0ywkPXMzU=; b=QV1tOT0SFz/Mhdoi
	jc5ZTgqhjdXmTzIp3aMEJOF8PcUc/Ew5fbm+fCk6AIqP9xTnAJe1NpGpcWOXSzKw
	yYwmiKMICbLmGOsbl4Cx1t0yKoG4G77QZAk/baGz0jhSPkkep3bP6WAmkvNCUZOY
	sXEkG0D7m0Yjl3XHzHyqgRjJj5qxOamvp9wT6OErTOnQJtIiGLgTlNQg70NTQBOB
	5NHuSQmDG2OGXr4Isd2OKC+Kc4B8155AoNgQ/OAaluyD1J9pSCN0bRG9yhWJZXVa
	GgBzODFX7B8MzU9cQTCNqQpNZ/M0q4cmYDA28rU0L71dEs6RR3PLkkj6NVuq5P7S
	mINdbw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7havvp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 18 Dec 2026 09:10:02 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-949b0d3232fso297689185a.1
        for <alsa-devel@alsa-project.org>;
 Fri, 18 Dec 2026 01:10:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585002; x=1798189802;
 darn=alsa-project.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9MV0nD1433ylnLxa5zxY6Mt88scTpQfUwy0ywkPXMzU=;
        b=d2TBUgWJLdVDAhdTaalZ0NM7t7N+YZUE4ohsKwkHba71s2n9nUTYwn5b2N7uM1ujoG
         A7OdR+lHjbTaDiR7UA8wpN+W5FKOEdH1m98YWSk03iTgaNPGq0+P30rGWfN25yKp0tyf
         7wbXgchMD2q/L4iai4IGpkLHE254e/8KIT1B7/3YJxXViqix7QfIamLqhEMN6NQHA8oJ
         YnO9Gnz6cTMj/tI9kLDITzHwsvdxBWKgFyY/Iu+GsQeVHxHCRw8G4WMt6QSqBXBJliHx
         ewXmKxo6fe+l2weDkXyVAl643FdQDhvmecH5DT492GZHez3bA2IeRcpTCPFjhtlGPzql
         By5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585002; x=1798189802;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9MV0nD1433ylnLxa5zxY6Mt88scTpQfUwy0ywkPXMzU=;
        b=cQFwKnW3C6FYUgRlB+sKe4ShoaW8J4d1QaEdheLqC3po2XaXpZDcdi2MP8E+2+yeLd
         360zOLB0XW+HSlav5S3Wwmooy41evlJ9Vug+0tooq4gfNLuOKhapus4ayPUimEgw9vVx
         888/fvP2znIHYlgrk8ehDKRdIPibSdjtCAEKcJWGaYhbVUJIcy7V9ivVMHXExpF8SEJ3
         BHAz4BuUptGCHZoI6KBwlz9J+BgTnbM97T/0lUS7IOrXTmNrHFaxSo3p8OsGcRb1BM9n
         1dgiFwVvQ/a0urRZA6Rblei0B7tt8pnr13VLrX0DTYmKokW7KOicKx3QoX8NZ75eDSfJ
         8hIg==
X-Forwarded-Encrypted: i=1;
 AL+hErFhLazlVjKk8DSi8XrYM3RL8rNxtkjo2viSCllIunoyifCgS6QFTbqIlkiMZHq89lWNuZbV/0xjA+wO@alsa-project.org
X-Gm-Message-State: AB4q+uEF6aIQaNi4BtnHWn//xiMDa3o4d9agWFwICEB8iYsbmNB2/N6y
	zTFuTCK+Cuh2YOcZ5k3a0xMWbWCG03mDc+sbgEpqry60A3ibn+5zBwrRj4xduXKrlLTjkr5s0gl
	r4TExHo1sczKcYiKGXCqAYj46wA1CTu+KoRI6mbQT16wSCHBGdoBiRy95gA+TWhPqtA==
X-Gm-Gg: AZFdTZc3wAkGcL4Wr2G8SlI7ftzdu8rYewif5oBO5fBrUSW+1D0RHoredTBegvKw+jS
	YbR/kAeCe4K5UuBB2YnAgzZk4QCv2nBz4tDu1CRlbAOqPiCS12k6YmPf/xzfFpsxAo//NrP5nfl
	FkLBoLX/aQVrpFAviaV61Wu1DiOu5snE+gdr3Zzuii25EhTCYBJIALEo2NPxttqN6TlL3dHqtD1
	UwQHvQ7hFP9UkxWVnb7e3m1XwIAYDurUgm2PlylpMps3J3WTIXs5IlXGjaQOcQxBvFJpAhe9B2t
	GpQm8bTtcQ2sXh5R3o2c0ogeMslccFUoVzXzpmrW8B4vwLSgX5egiApqktDKMtk7kUzaSTkFlJX
	XrUwnn2EH8MCn7W2gLkMvlt+OnstB2mvC9ccl6APLGEy2S8JjWw+FVWgA40YQ0hX5PltWIoLEZa
	k/L7YDjmCr31ui
X-Received: by 2002:a05:620a:a813:b0:94b:5b51:c346 with SMTP id
 af79cd13be357-94f11c0d109mr708867785a.24.1797585001979;
        Fri, 18 Dec 2026 01:10:01 -0800 (PST)
X-Received: by 2002:a05:620a:a813:b0:94b:5b51:c346 with SMTP id
 af79cd13be357-94f11c0d109mr708862385a.24.1797585001445;
        Fri, 18 Dec 2026 01:10:01 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4ea58396485sm18561321f8f.8.2026.12.18.01.09.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:10:00 -0800 (PST)
Message-ID: <98cfc3f6-fb4e-41ad-8191-2ad3a81ab9c4@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 09:09:59 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 23/25] arm64: dts: qcom: glymur-crd: add WSA speaker
 protection VI feedback
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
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
 <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-24-srinivas.kandagatla@oss.qualcomm.com>
 <2ce79e46-62e0-473a-bc04-726d6c2a59a4@oss.qualcomm.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <2ce79e46-62e0-473a-bc04-726d6c2a59a4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX063KdxfMQymx
 /EWaLGk2PMfibclmF+kkRj2y8H9KhscVu/OnzL7otuxTfHPXVOvc69ppgh+ciuVjAeN1Q5XoT3K
 3a9sCSTTUtRjgX9iKxPV5v02wHnDmmHSbrLlsidrW/PDJVDHdP/39Wt7xnfrpJV7f3eG5Bs7w4J
 X6QlOA2cBqET5/sXW9ZfVpDCE94qTopzJcow/+X95qNuS/rbJ3sgf/1lFnWWXzuGLASMwIOms2L
 2amPFn40U9RyEUr0cY6ajEqEENzfnjw0WZghib7FXnjQUAYsxgPSM8kokO6RLiqLgVmEboK8GFg
 hHCB9VRB1CsCLlGwrdTCfYZvmuC0nMPnFVCtrKU9Bg9u5H1EnMq4RvrEbovFBiNmuulR67SLntv
 +bjCEQ+UpR8LzigmnSz7VfEsZDdkM3JjXd065qJhJi2F6mFFXia2Sj6YKFBaxho+2yR4MIz20at
 yMUJ2dnxF047qzIYnYQ==
X-Proofpoint-ORIG-GUID: IUEGs-Si0kKEMHb-YN3cKA-Qh5pqFHWr
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24f86a cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=1_QmtBK7PyBu8Y27UPoA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfXzOHJ2azejfrU
 lqT19DXTcjYQzL0jCVbUctAy/VL0h2Ue3Wui2DdCA7EFvtXR6JvmVJGGB3+GabrFJpS21I4nssh
 +QWVTEpmG1uT7xZb+FI17IQiUriWvf8=
X-Proofpoint-GUID: IUEGs-Si0kKEMHb-YN3cKA-Qh5pqFHWr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180036
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: X5XTCN2QA7M5GOGFEPUDVMXY2YBGZP6C
X-Message-ID-Hash: X5XTCN2QA7M5GOGFEPUDVMXY2YBGZP6C
X-Mailman-Approved-At: Mon, 21 Dec 2026 17:52:33 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/X5XTCN2QA7M5GOGFEPUDVMXY2YBGZP6C/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On 12/16/26 10:11 AM, Konrad Dybcio wrote:
> On 12/16/26 9:03 AM, Srinivas Kandagatla wrote:
>> From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
>>
>> Add the V/I sense DAIs of the four WSA8845 speakers, the SoundWire VI
>> ports and the WSA macro VI capture DAIs to the WSA Playback link, for
>> speaker protection. The speakers now expose two DAIs, so give them a
>> '#sound-dai-cells' of 1 and address the playback DAI explicitly.
>>
>> The playback-side WSA SPKR codec DAIs sit next to the speaker-
>> protection VI capture-side DAIs on both WSA (left) and WSA2 (right)
>> buses on the same WSA Playback link. One MM1 playback open brings up
>> both chains via the machine driver's multi_direction_codecs flag; the
>> SP<->SP_VI control link in the topology handles the DSP-side pairing.
>>
>> Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
>> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>> ---
> 
> Sashiko has 2 concerns for each DT patch
> 
> https://sashiko.dev/#/message/20261216080323.19893-24-srinivas.kandagatla%40oss.qualcomm.com
that is going to be fixed in soundwire driver changes, i have not posted
that patch yet on the list.
Will do that soon.

--srini
> 
> Konrad

