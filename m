Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9194B606A323
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=Zi09b90u;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l4lWRbrh;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NUkOppoH
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 15294605C1;
	Wed,  2 Dec 2026 11:54:43 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 15294605C1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208893;
	bh=GoVG+8mtIDnVuUPa3MEpjoaisVikTF7YvuJwzTelL3c=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=Zi09b90uXUPF1W7grTwus7icYmCWKlXWZstqZQH3qkSlmhTJKVOeV4PBrAfeD7WD1
	 TwMZwa5MrrLQhp0x9ObWGL5PjM5DqixHHiGq0YTCnWVmBxeIwSgq7eu2aKRTKLh3XN
	 oFPdcDuLg3Nw+AW4pIGmSYe/ZAUIOrTPNXWdz66c=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 77E1DF897A3; Wed,  2 Dec 2026 11:39:19 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 73BD1F89C46;
	Wed,  2 Dec 2026 11:39:19 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id EC680F80537; Tue,  1 Dec 2026 13:07:00 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796126816;
	b=TSVCXw7TQgSypMnogMADDsg4uoG8/WkC4Q9uDoyRYvDc7+QOvrXZ2NanGdihxjtjUnwf
	 TaX+/J4molt9jcX9OB/TAIxG32hZn1GwJrY2eyum8Qdgg5MY/gZJopI79DbeEM/Os1c+n
	 j1hRYNP+ot9qCBeSq65FiA13RJhpmho4Ac35F0N9V1ayyK4Bx3StG+JrUEBvxTvxHSb+d
	 a85OOh6IKtJvd70LVe6o/7IA0HsIqS0GHPdlealtcQIbtohbT6Kimll5lAVpkUX918HxL
	 kI7w8OupN6tfl3aNHFBEEDFhDqhWeeKledtbtOG0XtwkwExlmCpBLW6ZJEfpbJHtB6w==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796126816;
	h=DKIM-Signature:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:
	 To:From;
	bh=GoVG+8mtIDnVuUPa3MEpjoaisVikTF7YvuJwzTelL3c=;
	b=UGA8C8qUnizZCVi/MXyG3twaAtfftiN3gs7lSE3szRju28oDFKA7AHlAZSMdfRTvqm7R
	 hdXZBf85JGwbQambDRtGkq5zqcF7Sr4SfJKntcrkjqQfjVdUug7TcfTyKWfH/1pyH9jDp
	 lB4BSzPRyH4P9o7GFdOzvrVMT0syml9efVWWAUpCc73uUeyRh2XJwdHpe9/qPfXcAmFXC
	 sG6xApOwSrdCwf4abJ2aQa+Bi57BME2A/Z3U5G0SwiRC3omWD5Ga9OAyOkXZSGGLn2yRo
	 4sDuU8b045QTMaYvpBYGM2VMGAaDvpSohRTphq8fDAnZ3nnhjKllMXl3nKEPl9N8IjQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=l4lWRbrh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=NUkOppoH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 5B513F8012A
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 13:06:47 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 5B513F8012A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=l4lWRbrh;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=NUkOppoH
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1AQSbW959362
	for <alsa-devel@alsa-project.org>; Tue, 1 Dec 2026 12:06:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Me+o5eqemxO5yoLsNWAJQITZZmJQAinb/OR6g3UUuWA=; b=l4lWRbrhRgqjazuM
	DdIsOQXKeZgoqMwOLUU3kk9IvVYLk1myM+FR+Jo8gf3cBqI+BQpaAeOlFQM1ShMw
	f+vL/xSac7RZwVlLEfsHG/yCLKJ0PEB7GvG9WnaNB5cnU2bTF2Ah7SdBThgUWwXa
	YWRyynx3MMkcvBuQlt9Zwx35O0DjAZlGACaJWrd9YQDS9TZ5FWV+Nb7zV+Od2myV
	SfHEjYdgyM2/Z8QGdHVxDA2y/1ugNpBvjFRI+0W4IQuqzvwFmv8093wRoFu+YKKa
	Er2NN9j5jzcKrDnHFKBQqHQFM/GxcnPjPm5+yBw37iAkhkm+DvORpAi4GV68dEJt
	7ZWEnA==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com
 [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa21aae-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Tue, 01 Dec 2026 12:06:45 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id
 00721157ae682-8b4fc2d32caso163361827b3.2
        for <alsa-devel@alsa-project.org>;
 Tue, 01 Dec 2026 04:06:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796126805; x=1796731605;
 darn=alsa-project.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Me+o5eqemxO5yoLsNWAJQITZZmJQAinb/OR6g3UUuWA=;
        b=NUkOppoH2W8YydtpPw5yVmJ2uiUIKnWETW6hIFVAxhUW9y65nKmPppdzUlok6AVeQ9
         VPVC1Y38PYaX6iVq8uYLQBJjFcUg4BLo1gG9xt9oZ4q9LV1wGFHk84kV+nMKEoYN1v5W
         FlIvDTt5Qm8NSeXO8my3+I8Ns0YBVzxfFX/u2i0GwLXkH0a8g1Hr02EqLfg3kaL2Jyd3
         BF31QdhI5IYv/Od4+F4tdzo28m42Eo0jBV9plYxfw0gEf47MVvyOOS+1juY4GbHLOyFI
         8sqrD8h99wwwfPA/4bLOCyz4kOPY+Kuimdw4nPIfegTKkfTyvVVn86AyCFLgNsDFGnzy
         6bkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126805; x=1796731605;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Me+o5eqemxO5yoLsNWAJQITZZmJQAinb/OR6g3UUuWA=;
        b=idUtBHniQmCXkdOljctzNRnHxKe0jQVKV19dyKOcV8z3E0zGDf4VatoBbtHe2zyYeu
         QF+kCliudK8LsqFp+oxAmdY0PgChYJ0LTdSF0GyH+13nTK6Y57GlxwsEWrHGsMd64wqo
         mnixWInWqmGCMwj6tYGZFxpuATovk9svRwwVmMxH1E6IHtrh4mykyqkcK2zvc8UllrQL
         WZj5e71BmGFgOe1BceNEPq/PYrVEROuDx10oZNC74nxzes36zKqsiFS0HX4jTiF0ZTuN
         8PK8H5wtyUcyLVHgFlcFSkRmVI8iWA4nUz+0jNPuxeMjKNmYIpz9zVpao5W/xBQysjl1
         s+Sg==
X-Forwarded-Encrypted: i=1;
 AL+hErGRKBWCIShIBBm4/oT/vWrfrfoM8pCCR8gKXCjOnTYdAdebZUyZC17Pg2FJSYXP0o7xivCGk53wq8Wi@alsa-project.org
X-Gm-Message-State: APuU4Z8biXLCdDLI9jX3keZGy4OAImqq02zKQUzDb86HybExXD45KLRy
	/pb49akhcW3MJxId/GbwUYw9dBJJDR7A6aSnTF8mIGPlZUlWT6myHhuVDEVOIW8RIOUDhaM6XNk
	oQcbEYNFNsGRJxSZKH3Ua5SYIXAwxXkwPajO2jLhgzO7CJ8H8sV49X6wr21JRqMC3vw==
X-Gm-Gg: AZFdTZfKNXhEm1/LBoYvk0YeAeP9PCFEDsJOGWWAPLR0oA5NZwx5JBJMS0BVWRQMg2M
	ezR7Ywo44PUGMTW5iax7T6WylhRYo1MvsuKP33a8wzcbyEUU1K3AJBdyBGJN8gblgJ2w93R1m+S
	YWoZ4htobEYXuDEmdNdycVIJdAzBKwLcK6LkAaJVMsfZ3hI2MizwFHN0rZZekMth54yaZbn8X2V
	r/nHGLw1a9R6MyJ7rCTOcB6UiV/9KnUtxn9yHEuuLPbnlswZK2oNHNvem+TgT+3eAuymZ4iaHuk
	ONGzNNi8JK3F3Y5IoJSueDNkPoYAaaogAJsbzfWmPpo4GSL5qYlROgZlBAksq+TovOxYN/O4Qwg
	7mivPSV2YV3I69a7J20BlLxfO+ElGBH3S1lIyJcHPQMOMHHXOlPwvP1+MA9mUJVv21XcBZP6ScA
	sb
X-Received: by 2002:a05:690c:dd2:b0:8b5:bc5c:4f8f with SMTP id
 00721157ae682-8b5bc5c51efmr28620207b3.48.1796126805514;
        Tue, 01 Dec 2026 04:06:45 -0800 (PST)
X-Received: by 2002:a05:690c:dd2:b0:8b5:bc5c:4f8f with SMTP id
 00721157ae682-8b5bc5c51efmr28620017b3.48.1796126805067;
        Tue, 01 Dec 2026 04:06:45 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf61e8sm73187904f8f.11.2026.12.01.04.06.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:06:44 -0800 (PST)
Message-ID: <e10d380d-8d05-41a7-a369-092cee4388ac@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:06:43 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 00/24] ASoC: qcom: AudioReach Active speaker protection
 for WSA88xx
To: Mark Brown <broonie@kernel.org>
Cc: Ravi Hothi <quic_rhothi@quicinc.com>, Jaroslav Kysela <perex@perex.cz>,
        Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
 <7e0e812e-6e57-4fcd-afbf-a3938407a8f3@sirena.org.uk>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <7e0e812e-6e57-4fcd-afbf-a3938407a8f3@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0eb855 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=tgImvmuW8_RmQlDDFqEA:9 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-GUID: Ho52yMEt_JKjpDr_WnXdAWBDUxDOxajl
X-Proofpoint-ORIG-GUID: Ho52yMEt_JKjpDr_WnXdAWBDUxDOxajl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0OCBTYWx0ZWRfX1lsUWsVk9FG6
 LqZ/6v7VMD54vFv7bmsG/Q3gmPeZ/2Y3FN0bMtoeWb8KNyMMB4EVyqOOrdAvt2vxC16IDxUwyap
 q7GiztfjgCANBFpgJPIoXDhhVw8qBD8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0OCBTYWx0ZWRfX2DYGithuUdxT
 K+7Ks/rw8qEEIwOnoXqHqqBQA9W/xCyS4YdOA4RTRXbjbslKZRc0MsgvUlIcgf6+AY3uyZm7ojG
 kdqTaO2r1SUKgkvhSDfoDB6pcvNjtmdYe5eXF4BQq7crnTTnPlzWL+ZrpJXZHaqlxkBL0u/q0DP
 mg9Lm3tz7ZFs3f/Mg/q8O3KvGNqRdbtWnTbs5W4/eFzQ9NnWIrZfMfkBRU4qUlHV5zulQhENHej
 7Iukn6fjdB5JibOFUx9YnY9GIyZP3DaQixeZ8NMBx0wGWcCv5Thvv4UHmoaDs7RTGl7cMlMsv3V
 QpVXS/zomIhjxSutffdDokwikjCvxJrtn1LSCfueETtwsDf4gYoGsPweL1jAvF2j9/Z+kKnuf+a
 neLC+VfKNrMQ+WeBsV8zPYgm7dk6rfd0MU5wHQaNs6dFpOmeUY9tnEKo5CZKsYOCcYPEQBfYrGI
 kAE6/vMhXQh9Srp/qLQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010048
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 5VVNJ3JYXEOGATT5KIMACXYITYBNYT6T
X-Message-ID-Hash: 5VVNJ3JYXEOGATT5KIMACXYITYBNYT6T
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:36:05 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/5VVNJ3JYXEOGATT5KIMACXYITYBNYT6T/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On 12/1/26 12:04 PM, Mark Brown wrote:
> On Mon, Nov 30, 2026 at 09:22:34PM +0000, Srinivas Kandagatla wrote:
>> This series adds DSP Active speaker protection (SP) for WSA88xx speakers on
>> Qualcomm AudioReach platforms. It was tested on the Lenovo ThinkPad T14s
>> Gen 6 (2x WSA8845), T14s Gen 7 (2x WSA8845) and the Glymur CRD (4x WSA8845).
> 
> This doesn't apply against current code, please check and resend.
Will send now.
--srini

