Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B84EC606A330
	for <alsa-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=fARc6M9U;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BHSBaHJE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eYhlV1wM
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 2EDCB60362;
	Fri,  4 Dec 2026 20:41:35 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 2EDCB60362
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796413305;
	bh=kJkydJluls3Fao5OdhzbEmgcDylI7FjWYjSh2Cl4An0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=fARc6M9UkxL/cg+Qnv7heTEuDMXKrlThu1hH7uaKxToxvxQwOCsTj2klOx4udFTNo
	 UtLZdaDPc7NUG0unNppoF7/5DP10x2X0jZ5KFCN0j6sANHGAaZR80Rr9GDPlfe1tkX
	 Un7Cwa6AN+uKYLfJjApu+AmdxX33jagmG6/ts1Bg=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2EEF2F8068D; Fri,  4 Dec 2026 20:40:35 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id ECF76F8067E;
	Fri,  4 Dec 2026 20:40:34 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id E03D8F80552; Thu,  3 Dec 2026 14:43:49 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796305427;
	b=Q+PxavqHsoukOLmJ0neo8waYcljHYuKxDJYuHMGCLqXROXhIxmhJcwsabsBFiPlczPRI
	 pRr2GhpN/+xWf+AVEiqRWt65AU52XkwiJKoqDDlTd1gBK6X3rrcvMd6nW9mdnHUdtHGJg
	 nmbCybZZVRSXxj3vZBu6tHH7nP1q6WloNaFRmvwxKvJMPyZ/WMpt1ub8JpDsUDRlsI1uN
	 aQWYdlz+ShDpMPtcJmDczCjTAyR9onPj+KJiBnKOR92iyEDn22oTxgO4UjvNQQokLcxIw
	 AdU9aTOLTmqJjyWBybe5MknIf8j6aUtDiL6pKZzlisPC/YfFhDYiLKgQNCEWXuz8T4Q==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796305427;
	h=DKIM-Signature:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:
	 To:From;
	bh=kJkydJluls3Fao5OdhzbEmgcDylI7FjWYjSh2Cl4An0=;
	b=PIlBmIVRgc+zzFhdFU6hD9hnciTLK3KFHtXnG8fe/uUTzvbJXUf+x2U7THvp/p0TJmfh
	 S70/oKXSFWLKBIR8UVizsxVEr50dxz9WdxemCcg+76jK/vbSTvLnrj3+2nB6yYXS+vSzb
	 0zQD/Q3oDBtxgAd96Y2oebEc2natyy+yUV8XJi4ZEEOCNWCmEPYuIEjNZz/+p61AG3y9m
	 jp1K/V7dq4zfGsvEOdH6VpG0lGycx/76eVLBXdlvlgTVLllMC7NoGPM43YVdWwgQwBrhH
	 C8eoS/eGovvDuOyO3po3ovff1DgXf3oBKb1cyT2PBJlUxIib/Yore6Q0WMPWosRHQQg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=BHSBaHJE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=eYhlV1wM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id C4393F80495
	for <alsa-devel@alsa-project.org>; Thu,  3 Dec 2026 14:43:45 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz C4393F80495
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=BHSBaHJE;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=eYhlV1wM
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3DGCsh2089747
	for <alsa-devel@alsa-project.org>; Thu, 3 Dec 2026 13:43:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MnI02aefa3iCzvh4OBQ8uhs0YyP9GbnzVCg74epGLtA=; b=BHSBaHJEl4be3SDs
	tBabHjxC1RUCjB4e6JcskIWSlsX1gdusxQU4An4uD3lZzabuCTB9rbFBzJTkwiO6
	QRgRm1SYhLnwAHxYDn2coAkZ+ksjad31PoIxUJu2onhva4b5CyNo6xnG2ECyZNJT
	oPLNLP4sTV16tF0chl2xLrLsB7rROi8Wr3q8g+HvPJ11lDuXBt6le+6ZKVmjGz5Z
	i4M/i7bp8e3OIiV8PSHlXlAPAUj1oeVIkfQ9AHDtpE5kSLH681dAGbORA71gQKJD
	MdhfT5XcbNhHWOHg+i7NZTKrU+r29Aczn61Aj7pgUQJMlne/NEqTWUjqymLXRlwp
	bBYRnA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com
 [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6duru3v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Thu, 03 Dec 2026 13:43:43 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id
 ada2fe7eead31-7d57f6ea49bso2694453137.2
        for <alsa-devel@alsa-project.org>;
 Thu, 03 Dec 2026 05:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796305422; x=1796910222;
 darn=alsa-project.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MnI02aefa3iCzvh4OBQ8uhs0YyP9GbnzVCg74epGLtA=;
        b=eYhlV1wMcxEKr/obRCwJh7zoMCdTUPbh6ueoVQVqx3RL5+7160JiejXprHSadjeK71
         IHumIbLfAKPhLOyVj77WUqUkIkUNIoDhnXmolVbcbE6A87TVKDJ+2BCz1DWTgFvWG9p+
         NktdutO0aQnn1mnDbM9s2s8HP83pMkmg0obq+3WYNKu7m8SmepROzVhhlilBgNm0IM5i
         efc6E08mzDBlAGAwDLxi4qn6aAW7Fw5XWyTA2OuJGxhb4EaNC85GrJpeBs7iTRgfS786
         3b/8cyC9/3WKnR8L9xGRjpEyplHGoHbTqxHZITcqn+M7Bo1Guw9UrOcOcwjL2az1ir2V
         JQLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305422; x=1796910222;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MnI02aefa3iCzvh4OBQ8uhs0YyP9GbnzVCg74epGLtA=;
        b=dhLB9rPnan0a0HeiLazTSDVRKcjp5ipZppr7IHAkfcS/XXdmg/jMyCoEHyrHD2PjyV
         DFtYsPLn2IWK5TT5BMCB7PAGWKhB0/tYbMdNkAyV66coDoBUD5D39AsqnOetC7AmtOzJ
         NlWtbMtlh4qq0SGd/sPIKT1jFDzV6LWIcimOX5y9k5GtA9nXPQH4FeMma2842csXA23J
         BwJfdxVGYfW/8k37puaqMIPCu14KQmW0tKfBW8rM9fO8t6DmcxkFkBzuN5TGGz0Db0Ky
         FMnTi3rPw6SOXMixDde2sKxLlyJoKdKDCKzNelYT79Mpqo30EgynjRHnJjUedlC5QuY1
         I3WA==
X-Forwarded-Encrypted: i=1;
 AL+hErEODnE2G4xiHxB2nknMSPd4u8vzlBILrOUJJaCR+uos09OOEwcPE0Qcb6tyLK9i3i0EahrMFaS37hiX@alsa-project.org
X-Gm-Message-State: APuU4Z8s5++uGF1zOoBpfQhf8gN2gbIPpLGkFgT2tUBJtqi8jNs0fCn5
	A5rL2JO7c65/Dw4eFaHUTLcLwPkbImEkCsxlbkx7X9sxP5Q22egxkIT0rNHW2ExhCyaiWuGZXtZ
	aLBrUdil2zgCjTMhjcbrVc1hSNnqIG4c55LXJ85sUw8ui2q2bUG3evflGL04gXATgQg==
X-Gm-Gg: AZFdTZcRU0oPSHLUQzqDWzCcybi1pBoFfUBGLfjcg5PyyPFkP0rCqcu3JsXcPP/xJAt
	oCcpx2kN2TKtZLc4Y+9Sg68jxX2vFn7YVbC1cVhJISFqW7JDDTFRz6QxlR6mMBKgAcEbZfj2Jpo
	KN4w52kx7iuNRgjRdXSJofc9MmBDBVCNwrdiwUI96Px2rLnH/Q91ehdXPMXdkkkCkctblqxDR/S
	POYE3MDT2xy3fM9PCRQp/7zajwj5tZG7fw+AWqFwqkIrPD0/ESWom3DX2HZNuhsCTzZNoU4oX2U
	hYsnf7HbL5UYeVAFj2sUKE970xrQCmBVe+Fs0wBW+L/NBBJ8+XpeHmkISkQx3U0LF8n9D/o0lqk
	/Jk6OS7+T4r8FpMxy4Kj1c2wE6nOvZyvv0CVuq4l6qW3EmD0XwSIPDfXh4V9nWqtWX/HzL5d44K
	Dq
X-Received: by 2002:a05:6102:509f:b0:7cc:b162:ea33 with SMTP id
 ada2fe7eead31-7d73959f3cbmr27521297137.27.1796305422572;
        Thu, 03 Dec 2026 05:43:42 -0800 (PST)
X-Received: by 2002:a05:6102:509f:b0:7cc:b162:ea33 with SMTP id
 ada2fe7eead31-7d73959f3cbmr27521252137.27.1796305421991;
        Thu, 03 Dec 2026 05:43:41 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm86583371f8f.16.2026.12.03.05.43.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:43:41 -0800 (PST)
Message-ID: <cf855506-bd89-4ef1-9a71-fabc515e61e9@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:43:40 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 22/24] arm64: dts: qcom: glymur-crd: add WSA speaker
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
 <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org,
 Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261201124753.196748-23-srinivas.kandagatla@oss.qualcomm.com>
 <6771c9ca-a0fa-4a90-94a2-5ddf7983f382@oss.qualcomm.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <6771c9ca-a0fa-4a90-94a2-5ddf7983f382@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Cc8QuUl5ZMvJ_DpRGQfS4ikwv2odSN00
X-Proofpoint-ORIG-GUID: Cc8QuUl5ZMvJ_DpRGQfS4ikwv2odSN00
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b11720f cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=1_QmtBK7PyBu8Y27UPoA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX0G5c+3EQkuR9
 nw06+AmfG8BkvILb+qFlTs8U5ycHpr0SGf9ficfBaJAhZAsdxBSjaQtquEb2oygPP/w+XsW+0CJ
 O6+LnHbcmPdrOxdDx9UhAVmCLCl4X+NUyHlahkqpxhI+O9hXhG1Cl6oZLznUt28SY+iGZORehLz
 w2D3UI2EYtE1UV2dVqLeq43UvYnObzc0OUwVVTTEULciqLTciEt0uRANKmbsZWSRxiZMO3ZvyCQ
 Q9SFqibRmlAcGgoGzCxki9HHhvMpmt9xRvB0C+aSUzyvIolEZS5M6G/eMEAmp5rWO2Yx4n1ZipV
 Yx9y+Fjm5upOzgEn+eR8g41oi4v3CaUvRC7c+Yl6SKHRjAtR6QIecgcF4M2cfG4/dbTkoMxGBGF
 t7cUwjFGutpyX1XI7tAOwKbekRpO6mjTioDkczAJXniHXOVoeBrvOVHNYkdgGz7NcsCjoaLQGio
 ioC0lKSpEgm28+GnKnQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfXx3bKvvAda4c+
 iQ9eGhJLxfnRyu0QojaYa/W9DUA5QFNkKwBJ9NgYa1MAGmOU3AGlIFPTcwHNeIo848Rx9KnamE2
 gfSEqOrgH7HoPXhQsOMJEqLe9pMNt4I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030054
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: I4A6MTVIAUHVKA3GEFMFPWSQMDOPVZZD
X-Message-ID-Hash: I4A6MTVIAUHVKA3GEFMFPWSQMDOPVZZD
X-Mailman-Approved-At: Fri, 04 Dec 2026 19:40:07 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/I4A6MTVIAUHVKA3GEFMFPWSQMDOPVZZD/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On 12/2/26 9:30 AM, Konrad Dybcio wrote:
> On 12/1/26 1:47 PM, Srinivas Kandagatla wrote:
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
>>  arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 20 +++++++++++++-------
>>  1 file changed, 13 insertions(+), 7 deletions(-)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
>> index 58158b51fe29..93bee2a97e54 100644
>> --- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
>> @@ -257,10 +257,16 @@ cpu {
>>  			};
>>  
>>  			codec {
>> -				sound-dai = <&left_woofer>, <&left_tweeter>,
>> +				sound-dai = <&left_woofer 0>, <&left_tweeter 0>,
> 
> I think we could use some bindings for this, perhaps 0=AUDIO_DATA
> and 1=VI_FEEDBACK? (the names are very tentative)

Good idea. But I dont want to put the series at risk for delay. I will
keep it as it for now. We could always get back to this enhancement.

--srini
> 
> Konrad

