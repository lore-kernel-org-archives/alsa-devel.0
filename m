Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF15606A323
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=WuFx3/iP;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bGHOmIQr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XqDjnP5X
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 06B8660792;
	Wed,  2 Dec 2026 12:04:12 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 06B8660792
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209462;
	bh=9DU339eYGVVftGchS0XoboEsxlVpHISeimTsuS0mg+s=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=WuFx3/iPfFuKHCXpXLZFAVuEPyysbSGEG5lTTYX9NLu8hEzGu0e7v9B2LqSgHD02d
	 ewYGPEXnhhqLSWJwl/jEsOO7KzpnQUYZ+CLHLQLCsERjJWX8r1jvrGMoMdyA2rHelX
	 nkrnbWEW9WZT6lIqxOEJ1w6W6pyRpolYf+olgsbs=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D81DAF8984F; Wed,  2 Dec 2026 11:41:59 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 92313F89F6B;
	Wed,  2 Dec 2026 11:41:59 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A9EA2F804B4; Wed,  2 Dec 2026 00:37:01 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796168216;
	b=kiD8cMZnvcvGklLM+eXQppDuCugrL3FmbOekuQcy2tNKy5G3EQbu81012CXsO/160gON
	 Zc5cw/DTrsAgccwPY/Fr6PBYYOG3cfBfnr8iPGaLy0pXAWw79m6BdfMOehCK3GK2tRfjm
	 i0PI+146gmbUGum6UWg4lO07/NOxgbFcsfgrpkKdOgqv4bYi2y5GIdoIPRfOp+VRf7b1I
	 fgVYzSuPQYF8B1D1bLs+TbkaEsainY/BYMXxq+/Nm6K5l7QfpwE3wBRzW1P6uWIXNnEZ1
	 LyvgjHnEz+elePUQYfEfshgvXPPqwfs9/Wr8SK8neG8mCmGznrK9a6vYADh7F9H+yrg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796168216;
	h=DKIM-Signature:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:
	 To:From;
	bh=9DU339eYGVVftGchS0XoboEsxlVpHISeimTsuS0mg+s=;
	b=fchPXRR/DyRS1TTxe73ItUALqPIpg51K41iWojPq2l4ua0/reDhG+mZNg5/50PEGwm8g
	 rfBGW/3OIP136UCxo1NbINddUSGLjWYHUXTR/Avy3pGkK4V/MsiVs9I4FWzd+OhEgdzmI
	 BjjkEjBD4mOTX0CMYA/nzzThmYXossNb8ScleqhjgewKQjsolyDmnwyqtw4LEswtBRJ1E
	 pr1XZnAqngeyS8dF7nw6kBxlRzHsJHJv4A/VZ+of/1GBCEOrdUUO8yKZNO7sy+xwDkvRB
	 sLdP6u8K7msmZ6oBQLho9Fl3bP303wdpqUHLzbP3cJicDuHPWuFg1wOsO+XxuXF85pA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=bGHOmIQr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=XqDjnP5X;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 8BE31F8001F
	for <alsa-devel@alsa-project.org>; Wed,  2 Dec 2026 00:36:54 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 8BE31F8001F
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=bGHOmIQr;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=XqDjnP5X
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1NV1073135055
	for <alsa-devel@alsa-project.org>; Tue, 1 Dec 2026 23:36:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aXFedIOowDrC9LajYV37sgSIKjojOD1AZ/uOdUDUv1w=; b=bGHOmIQrSqjZ9lot
	5NPh/4hO4R8i+EgqZ8UUjlYwBJJUIZiTrbD0QckNEHADaVwqEYYGcjzwV9HuTA9q
	lFw1D8nPFGSkmrvCXmhAYPUDwW1V73zhDct++6pfq5DdtxDo1+8SqOemgv1rodMy
	AUWEWARTdSWFL9zM9dptoJC9VpH1Oom/nQULouwxkNObOtMlNPx/HQB4lfGYrCsi
	i7az6j5eIR6XqiFmS7+jKfHAUXsuxvPBOxAA3MIdUDPPzaFEbmQmha/fhb+Q0wEE
	2XfTXkXsU6jFkhrjHW7TF3G2Upk+RzpGPHRZuFncfVCwBNDnVDwmSCbdBk4kEBbF
	1YDjJw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vhf93-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Tue, 01 Dec 2026 23:36:51 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93cb7f9bb86so2348222385a.2
        for <alsa-devel@alsa-project.org>;
 Tue, 01 Dec 2026 15:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796168211; x=1796773011;
 darn=alsa-project.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aXFedIOowDrC9LajYV37sgSIKjojOD1AZ/uOdUDUv1w=;
        b=XqDjnP5Xo2FN5/YMLO9hPIoIWwdF1VkyuCj3gBNfHStRnYPrAYOmv6+2lN7EoVtBBy
         QSDI3zf5QFWUan//bnOZUbA4y0KAF0FDraWhIwvDrpbArEdN7eSAzMrIER/V68WkTgaC
         gJn3iAUGxL6jRAGiLQnaNqeDRf4IUQEXZ9sgw6t4cda7Cn/r5QHLKWdBFqwyDY63vcLZ
         2ze+mg+lQOMUFjNDFzKXfr2sJrFwCknt9A/ZzbgO4MxG7snasqxp+42zABgJRNUmFGNS
         tLwX0wb2M9M029S17NiafYcn4ibOtiXc2H+PmfwfKv+wYK3JgFKr7s71UZmbM/+4RGio
         gXRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796168211; x=1796773011;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aXFedIOowDrC9LajYV37sgSIKjojOD1AZ/uOdUDUv1w=;
        b=gnZL8BnasZuArcQj96B/vDC31hrW11pY1XUWE2FNGlXHDCfR8PF/nQCQyWmHwd3FCq
         tHAAxPsP+n9sgY/pBsmGyY1QKma1guM1dUp9O2UJY1W2N/lv9mVoeKX/es1WF6R8mDnx
         Wu25xHezAI4f9T2Lpv3TgA7C8JiDES2Nbo8sffXSb0ITv95AnoQDJKvOZinZsld9AIaY
         6o6TiunwZ5mROY2lH3DW7AvfOReiFV+zHJRiya7aY43C3RLXND0urRm9ff9qPKP9lwps
         zUKdMP3DbYsurEw3l6w+Q09LvD0Sr26/i2WRBWGcy/9XPMNDWbKoOXB/0PZEZK8i0UEu
         COxg==
X-Forwarded-Encrypted: i=1;
 AL+hErH8TTAMRTpE9r9wH2OHlGONTpzaWG+y22DnpdVWQxvsgjKYUHexgKSxn9FiwXe+PsC2JDJlSU7YMsNp@alsa-project.org
X-Gm-Message-State: APuU4Z8h8Skxq2C1DBaeaodCkAAb16d6qdlNNxfp0h3dFuOv/275YCti
	Qa6M3RlnZYBEJCciQRcTcTqUh/oWocbGGpPnyoysl7mn6kvsbM7ShqHj8JBNwV+50mCMh42JTtF
	QasAAmaQSnTW8A7X4DQg/x2YMyP8Vka4lNPoNqCwEsNvJ57Ude0Pzr0hgytygMq6o1A==
X-Gm-Gg: AZFdTZdqhOFiO3/Gv97awiaKOEX6Ds4PzyeEDmae9T0uOORsPwZL5Oh7hLSg8uviCWs
	W6OloyurV9b18JDdx5umFH9DbPSfAPwjZCJFgwAUMaBIT82Rm1ctRPk1VKZGPKeHVRk7Y9r75lF
	3kjfvDWeuoXm0fdzoWaFOgPMWPfKKpkOwbCc9n2ugB5w150++GYk2eEIXwdhmCr3ggyGOhIkdqA
	GCgqSJdrVOAyqp+R45GroflTsm1113TaDys5spU9eXzG2BCM/SoNG2mLGCodjcLsQIi1yWufC8u
	NSSMTLhCI7Ze6lrG0NfvkC7ZCt3DfDtH7q8QweQzUqK9GysMiKlvQNrULUfQss+XwhRQ9hhTK+5
	NlCvVciybmDpTOwKc04jJLQJxD/HsAyr8c++GV7pZO/2koQ9AILeYgIxQoQJoN8Ve7xnjMUnuXy
	+S
X-Received: by 2002:a05:620a:2956:b0:949:70ec:7e76 with SMTP id
 af79cd13be357-949ba80f78dmr6731888985a.1.1796168210572;
        Tue, 01 Dec 2026 15:36:50 -0800 (PST)
X-Received: by 2002:a05:620a:2956:b0:949:70ec:7e76 with SMTP id
 af79cd13be357-949ba80f78dmr6731882685a.1.1796168209929;
        Tue, 01 Dec 2026 15:36:49 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id
 5b1f17b1804b1-4bb8538b09bsm1926932275e9.4.2026.12.01.15.36.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 15:36:49 -0800 (PST)
Message-ID: <1dbe1208-dd21-42be-a005-f2cf4744e12f@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 23:36:48 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/2] soundwire: multi-direction stream API
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: Sanyog Kale <sanyog.r.kale@intel.com>, Mark Brown <broonie@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130224018.20359-1-srinivas.kandagatla@oss.qualcomm.com>
 <15407490-13c6-432a-80f6-ceb8acf5112f@linux.dev>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <15407490-13c6-432a-80f6-ceb8acf5112f@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA5NCBTYWx0ZWRfXy5peYp8SgvTe
 lygVKlXcK4vR4g2ZK7YLEn7NSX1vPUTHhada7kq73cp97grORqpRvZRq7gm/qdjzPKucp9HM+JC
 6CNFEazKUPpInlASHBIdU4cX5nO85KaQLSS6oYIKkJTtblSt3PQlIawIBPmDYZxXM7NuAyswxT5
 5XIkw5IaPbcAxl/lPbtFJtYVauaQoGnLAN97Bsv2VP1Cpw+bSBW+Yds4iKd02/C3VdPXoXvsg4p
 dzx5Lo3a9ZUX0CBHjfHqxFhpckpNOg7z8+FVs4r0nJdJnGTSwOm13sg6Gk3PbMpTsEM2Gr5LCe4
 qGL7PA/AV81ipH4pNPfHIehZ4qlpab3iPqP57mY3+KPl+a7ssrfKMIJpDVoPhgzyVZfRKVYw9MR
 tCQXIeXc6KKZ3nGUe3tjrjEAESd+pOzPjfZ6VomNz6twbFLWjtsXAe4rH9CTTLdUhxiU/NmABB2
 0tA+ltSXrxm/HEiA/HQ==
X-Proofpoint-ORIG-GUID: UzQMbUV4liiaZciF6WSj-6zAPjEVv1Ek
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA5NCBTYWx0ZWRfXxCnoJahEFzQF
 dPDtgkJVwKtnrd74zJC0aru0pTBRLE/BoRjpjLZQ70IpcNdT+FvVcwT8T1xN9UM14Rv0FoC56ah
 PMg56fJNVqt9KAOzLqxTiPN4/tn3++U=
X-Proofpoint-GUID: UzQMbUV4liiaZciF6WSj-6zAPjEVv1Ek
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0f5a13 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=FRUnuQ5PnN9o9O2sSL4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_05,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010094
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: GLHNRPDURWWEANAKRJUEGZ6XF6E76OIX
X-Message-ID-Hash: GLHNRPDURWWEANAKRJUEGZ6XF6E76OIX
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:37:24 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/GLHNRPDURWWEANAKRJUEGZ6XF6E76OIX/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On 12/1/26 4:44 PM, Pierre-Louis Bossart wrote:
> 
> 
> On 11/30/26 11:40 PM, Srinivas Kandagatla wrote:
>> During Speaker Protection patches for Qualcomm SoCs, Pierre suggested
>> that we should add support to multi-direction in sdw_stream.
>>
>> This patchset is to start that discussion on how these apis should look
>> like.
> 
> Thanks for starting this!
> 
>> Some SoundWire codec-codec links drive more than one direction on the
>> same BE and the two directions are coupled on the bus: they share a
>> bring-up sequence and want to fail or succeed together. The first
>> in-tree case is WSA playback plus V/I-sense feedback on the same BE
>> (DSP speaker protection and thermal/excursion feedback).
> 
> Humm, maybe before we start looking further, can you clarify if the
> feedback has the same format as the playback PCM? I vaguely recall that
> some amplifiers use custom formats, e.g. 10bits, for IV sense. The
> resolution doesn't need to be as precise as for PCM, does it?

For dai links with multi-direction flag there is a fixup callback where
we set the format constriants for VI in our speaker protection dai-link.

> 
> I initially thought that we could combine all ports for all
> 'constituents', but if they transport different data formats we do have
> to stick with the rule 'one stream - one data format'.
Not necessarly because the format for codec-to-codec like in this case
is not necessarily same, VI module only supports fixed format.

> 
> The second question is whether the goal is to only deal with the
> direction problem, or if we want a way to 'link' or 'bind' data streams
> that need to be prepared together and later activated together. In that
> case you could simplify the API to 'sdw_multi_stream' and forget about
> the direction?

Its both. That is good idea.

> 
> The feedback in your example does flow in the opposite direction, but
> for companion amps the data comes from the main amp. SDCA also has a
> concept of a DSP-generated 'enhancement' stream that would flow in
> parallel to the main playback stream.
> 
That should not matter I guess, in that case codec-codec without any
multi-direction flag should work.

> One important point is also that the concept of multiple streams is
> 'hidden' below the ASoC dailink level, where I don't think we can work-
> around the direction. This API would only be for low-level data that is
> not exposed to userspace, ever. 
correct.

IOW the Linux drivers would provide
> configuration capability but no PCM devices/DMA support for those
> auxiliary streams.
true.
> 

>> Today callers like sound/soc/qcom/sdw.c hand-roll that: call
>> sdw_prepare_stream() / sdw_enable_stream() per direction, open-code
>> rollback when the second direction fails. The branching lives in
>> every driver that wants a multi-direction codec-codec link.
>>
>> -- DO NOT APPLY THIS PATCH ---
>>
>> This RFC proposes a small first-class object for the concept, so the
>> coupling is expressed in the type rather than left to caller
>> discipline:
>>
>>    struct sdw_multi_direction_stream;
>>
>>    void sdw_multi_direction_stream_init   (struct
>> sdw_multi_direction_stream *md,
>>                                            const char *name);
>>    struct sdw_multi_direction_stream *
>>         sdw_multi_direction_stream_alloc  (const char *name);
>>    void sdw_multi_direction_stream_release(struct
>> sdw_multi_direction_stream *md);
>>    int  sdw_multi_direction_stream_add    (struct
>> sdw_multi_direction_stream *md,
>>                                            struct sdw_stream_runtime
>> *stream);
>>
>>    int sdw_prepare_multi_direction_stream  (struct
>> sdw_multi_direction_stream *md);
>>    int sdw_enable_multi_direction_stream   (struct
>> sdw_multi_direction_stream *md);
>>    int sdw_disable_multi_direction_stream  (struct
>> sdw_multi_direction_stream *md);
>>    int sdw_deprepare_multi_direction_stream(struct
>> sdw_multi_direction_stream *md);
>>
>> A group with one constituent behaves exactly like calling the matching
>> sdw_prepare_stream() / ... directly, so callers can use this
>> unconditionally instead of branching on dai_link->multi_direction_codecs.
>>
>> prepare/enable do all-or-nothing rollback: on failure at step N the
>> earlier streams are torn down in reverse order. disable/deprepare are
>> best-effort (first error returned, all entries walked) so the bus
>> always ends up quiesced.
> 
> sorry, I am confused by the prepare/enable notation. Did you mean that
this notion is exactly same as what we have with single stream.

> all streams are prepared in all-or-nothing manner, and separately that
> the enable is also all-or-nothing? we're not combining prepare and
> enable, are we?
> 
> edit: the patch2 does suggest combining prepare and enable in the same
> routine, that's how I understand
that is how qcom side is implemented i guess, that does not mean that it
has to be done together.

> qcom_snd_sdw_build_multi_direction_stream()
> This isn't how the Intel/AMD implementations work, see sound/soc/
> sdw_utils/soc_sdw_utils.c. There are different callbacks for prepare and
> trigger, not sure how they could ever be combined.
>> sdw_multi_direction_stream_init() exists for callers that want to
>> embed the handle in their own state (dai_link drvdata) and avoid any
>> allocation on the PCM hot path; _alloc() is kept for callers that
>> prefer a heap handle. Both expose the same lifecycle entry points.
>>
>> Patch 2 illustrates the shape at the call site by converting
>> sound/soc/qcom/sdw.c. qcom_snd_sdw_prepare() and _hw_free() lose their
>> hand-rolled rollback and funnel single-direction and multi-direction
>> links through the same code. Patch 2 depends on the WSA
>> speaker-protection series for the multi_direction_codecs dai_link
>> flag; it is included here to validate the API shape and is not
>> intended to land through the SoundWire tree.
>>
>> Open questions
>> --------------
>>
>> 1. Future: coalescing the bank switch.
> 
> I think you mean that all 'constituents' of a multi_stream would start
> at the same time on the same frame boundary?
Yes.
> 
> I wonder how difficult that would be - in theory it's a broadcast write
> command that doesn't depend on the number of ports, directions or
> configuration.
> 
> One could push-back and argue that a single bank switch isn't really
> needed, given the internal delays inside the peripherals and the lower
> resolution of those additional data streams. Another point is that no
> one will have a test rig to check if the synchronous start is actually
> happening.
> 
> Ironically I think the prepare case is more complicated. One could have
> a first pass to configure the bandwidth needs for the regular stream,
> then a second pass for the next constituent. If that requires a clock
> scaling or the use of another data lane this could be interesting to
> unroll.
> 
> At any rate, this is a very interesting extension indeed, thanks again
> for starting this thread.
> 

