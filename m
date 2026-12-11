Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A7CF606A321
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:02:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=OoSFNjrI;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ecLCgC7c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aTUKwf4z
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 768326022B;
	Wed, 16 Dec 2026 18:02:42 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 768326022B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797440572;
	bh=1iueEQOqlrLlzHTrPfm+KBeDf609RLorFnBZ3Ttcbpg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=OoSFNjrIRIJ/j6GBig/GSs/S8OL/aFl+otmZ8tmQ3gKkLLcf7Nn4cRaMxvNII1hWC
	 r2iDu1zVOqhjivz7UgMZweMvgK1DmM3EyM5rAB0CZ5EnhgR79mrFdgd71VuhRgaof0
	 TmiTvc94P9REIxNItnD8jAvg6ar4kQCsRLXYfVcE=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1FEA8F80800; Wed, 16 Dec 2026 18:01:37 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id A3823F807DE;
	Wed, 16 Dec 2026 18:01:37 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 47F0CF80537; Fri, 11 Dec 2026 12:22:01 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796988117;
	b=PgSWgSILaYPzBnVRsmP5v0zDWt6Y3r1I6tRnCUxNTyuhY7fYfvcOOwp3YUletiiGbbkZ
	 2z7vIb60wWOGE7ZuQPMq5VjvQMU8gZG51JW0ZAfOBdAFNh1ajTmHK6a12e7ageoKHmirY
	 jXXavFuBNCK3RZlc+tChjJVfdEdHf4g+fiNj5Sj+zbkDkuZG4VRQoAqX6SGaxfel3SaiR
	 NJx8+lBVpioPGvNid4m01H6xCKR/shj2RuWul9rn2zymq07Vnx7Z8A+Wa2kWNrUXPVmNe
	 LGtkC8bzfKaYiWo25FLrr/GGFYE2dx+LHOgsn4ZQdfFuFVYbkXCzuwsnEtbZlOiUtlw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796988117;
	h=DKIM-Signature:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:
	 To:From;
	bh=1iueEQOqlrLlzHTrPfm+KBeDf609RLorFnBZ3Ttcbpg=;
	b=FtH3WqhBp1ZQVAUFBHFNPwLEFMDCrxhYkF2ngLHYPlFncKP+TfC/cBK92LwKWu095c4e
	 +FLeCaAa4Oz6PhNDUSM2WmrvuyQpGGBPz1KgHgoDrxGrRcuWLvbklzTVAOmX4vjrFWOob
	 97UENDfrIbhCJm6Nup6rUs/bkrbntHJJlheh2ZJDAQKh+gGO0bNRNLb0DRVI2q8rakePY
	 7s7/mDaSNCGGq+9Ug9xrYgju7daZGjRrE1VxbKiljlUuZzt10oQwqdUl9hArpSBMaYami
	 jk8ASmFTRJOCfMCJF8Q8HXl+Xq6AG174Oe/YY5fHHYXjqtrfsluydBKutiDXyimtGqA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=ecLCgC7c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=aTUKwf4z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id D646AF8001D
	for <alsa-devel@alsa-project.org>; Fri, 11 Dec 2026 12:21:54 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz D646AF8001D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=ecLCgC7c;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=aTUKwf4z
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8pgbV3513410
	for <alsa-devel@alsa-project.org>; Fri, 11 Dec 2026 11:21:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	80kAeY+KCuNDfbnfBdLJOkjb3i9lImvkdOtJBXUPpMc=; b=ecLCgC7cF58s2qCq
	s1NfWDb2AF2VHa5p63iBX8NWEamSKlGG33MYEupnqNLv736LzUjEDhaag0e3u8nA
	uYqLeCjrOAaohY2lQdjuRFfYp5yykmwZWtbaPKaGhtakk0FrkOWulJBNI5T/PYuj
	1E1sR7fXWmxR6AtjGsMRxXkM7RR/SF+bWIqlGapawDKoDzX4lM34vVjJqkn0bEww
	0bwf0+7UNSV6iif83lEmKRvzHlfSzEwdBKfX8VUB940RmeNhsVonN4iI9X4LyJNt
	IGJ/R6vPp9fAUH39ZQ61sDlN8J0BLKIrjyhnSJyDm/3wHKzbUe76qmx3VH6HX4hF
	+Uklyg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdb223-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 11 Dec 2026 11:21:53 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-5364f562140so9755181cf.0
        for <alsa-devel@alsa-project.org>;
 Fri, 11 Dec 2026 03:21:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796988112; x=1797592912;
 darn=alsa-project.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=80kAeY+KCuNDfbnfBdLJOkjb3i9lImvkdOtJBXUPpMc=;
        b=aTUKwf4zTE8hl/PG180OvvKIrpoN1tJvpZLLhqQypCAhhnAKjhRya4peEeoBciLbgv
         mC+qFJMSCflxpeVbKSuJDnNbQbSzbezYTDmJlLR7ZlD/qqFBzkLti0AP+ZqQYkFxpCPZ
         WNi09lkNLTss1EIyhzR5aQPgit9wrhJkPFQjs0yyfSb4oARIirNJLELCNA6rbJfdQVCm
         JXmGx5ovxri3SnR9k4kwGUhhUI5i0QAqGuXK7ta+xEAkVq38cbPhtw36KCBOOTmnxqFG
         /UZjYrt6ueBRUY+AYQIBtmSj336/UceyqJ+6vF7nkpWCvO1GlQiGxKDbKuaKnXnKY+3/
         9niA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988112; x=1797592912;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=80kAeY+KCuNDfbnfBdLJOkjb3i9lImvkdOtJBXUPpMc=;
        b=aOb4FzpcWUlqz/paV+9VCVXa47bU22x4yLFigX26rXyQfb5C1xepeTZMZzlWZRWU+r
         t47jjdjqnmzKQ8I0gRe/5Se7VLZ1IApCaI0yqXWzvhjoP7Zp8NucnI49oLQqkGBcXnp0
         GExtcYlaNn+dWcINtKGTh+tQpqD6E0PgbYULYDa34+dpaQYJx4BrdEynyFgYReyWlYWt
         cUA2AjEx6HtH3P1TgAvEih0ypjh+fnY5rUtqsnu+F+wLWhcF2DN4GA0n/FvcuhuYXRJx
         f+OowV3wwXArofdYgJH2/PE/Ocu343oPW50SGTn0OCTcy2U6tigpf4w2uYFxuVQ7FkLe
         5bkw==
X-Forwarded-Encrypted: i=1;
 AL+hErHT3fpEUOyLjMxIFotKdu3nyfUYlRewYUcblCw//MT6XbLwmzJ0+OgI9aFKv71fRzo4iZy0vgkdLcL6@alsa-project.org
X-Gm-Message-State: APuU4Z++tAFWvDEdf5RzjaOdTdeS8WqnuMOS5i+8tKPzSpmxP49KABj2
	xo0Ce7nNb+Sb4qv8nr5pgzYcrd+ZOvI8FLowVDy2mKpAxsjMMnrh1yVksQHyLgJQXpq0f+0gJa/
	cJeOCXyetcUoUuGDkJd8NTgpa8da8BEBSNyzm9luHniWzavIk4PUpo5M1afHrMxwpgA==
X-Gm-Gg: AZFdTZfupXEKyPzZP+vpFTBOvIrUZtiUUPLZZs5Ymvqyxv60QrukItYw8fwBruxCLVw
	RzZvFHkOjAS9beI2g+bZ1mOsP/7sSLckKW5DRWrTM2DGHVyEAnOBkK7rfrk+g6bRZod/oCuu9dL
	iAlWUsLSwGWWYxLTPUu4/3Ve2f1rMPwAt344wHHCdowHwPIN+cNutEbNdOUzaJdmntmQ/JzNXRO
	JLXLZUCuOSI5raj3a7XFG29OALhqcuPVo1nxLtif9XfYrT65IjpTQO/zLOqMp6oAxa+nxh7SEzF
	fZ/L1liF4MgIel/REj25CKAFexJjKqfQRI4sS4jGgDZOhXjYp9Mt5y2rSLLUqmr+8+Y2Le352Oa
	/R2J6Aln8edwFMLQvlktNamQep7HH1i43LFb2dcrowUcKS4oyal+stVDyu7xn6LK2dh2Qv6WFCt
	dekA==
X-Received: by 2002:a05:622a:1389:b0:55e:8625:4870 with SMTP id
 d75a77b69052e-55e9d4f3132mr16511761cf.5.1796988112353;
        Fri, 11 Dec 2026 03:21:52 -0800 (PST)
X-Received: by 2002:a05:622a:1389:b0:55e:8625:4870 with SMTP id
 d75a77b69052e-55e9d4f3132mr16511251cf.5.1796988111781;
        Fri, 11 Dec 2026 03:21:51 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4e3430b8aa4sm5292129f8f.55.2026.12.11.03.21.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:21:51 -0800 (PST)
Message-ID: <cf80422e-d6cd-41ba-b97e-aadb99accfcb@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:21:50 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 00/24] ASoC: qcom: AudioReach Active speaker protection
 for WSA88xx
To: William Mantly <william@mantly.vip>
Cc: abelvesa@kernel.org, alsa-devel@alsa-project.org, andersson@kernel.org,
        broonie@kernel.org, conor+dt@kernel.org, corbet@lwn.net,
        devicetree@vger.kernel.org, konradybcio@kernel.org,
 krzk+dt@kernel.org,
        kuninori.morimoto.gx@renesas.com, lgirdwood@gmail.com,
        linux-arm-msm@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org,
        perex@perex.cz, pierre-louis.bossart@linux.dev, rdunlap@infradead.org,
        robh@kernel.org, skhan@linuxfoundation.org, tiwai@suse.com
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261210181618.29458-1-william@mantly.vip>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261210181618.29458-1-william@mantly.vip>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: deAEwdXHwEI3cQmkEi1YXR8uZdg9eKCf
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bdcd1 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=NEAV23lmAAAA:8 a=hoNXsKQCc_rKPoSDKJIA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: deAEwdXHwEI3cQmkEi1YXR8uZdg9eKCf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NSBTYWx0ZWRfX6ccmhw29teBm
 o7sf2kBLdMnFnFmZl7y2zSwTFSOdZnHp6O+SCG/YEl/aPDzoy1D72PNOVqwi9n/ktAb8vTz+yYG
 ZiwE/57iLUqK0mP619jctsNQcCTc8313zE5MjieLLmXafA/aeMItcJ3bw/yHL0W36Y8/EUvcKPc
 L8Ktu8V69OFk/4okAbRX6+OfPZ1etKF+UBwunejK2IkVzaWEjiixgPhIjBhSamT0rjSvOUjrBWr
 URBf/jFea0Pkdi9alXKqVAFBpIuV594GTUHCXvZt8NPrxtFSdPuM3vjwGODk/xgAEcWn1sNbBTk
 1CYXDGEUY+WERXC8pesNlzSWgAFEwWGGW8h9js0uxph6Dh0kOlTKQr0pEQKdthePcgXSpyy3QaR
 zXrqOu/zH5nW7oVhBb2Vj9MusEXHd45zJwUWJ2ZE+3buD7HPuHm6KnbgJvPA/xu32WZyHjN5NQ9
 /GzLVaeCXh89p+GLRbA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NSBTYWx0ZWRfX0YK9a9K4IaC0
 WUftUTpUtv+ToThOyWGcKNV3NE/U3KB0XLA6r1Yv6JUtXxbq2ZaSI/Mx2Axw1qx1+zu6tyr3Wuq
 wTnjC1XmWHICOshM3zYD53LLEwhP2YU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110045
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: K6YLZX2HY4U3EE3D5MIXD3ENNX4K3NSD
X-Message-ID-Hash: K6YLZX2HY4U3EE3D5MIXD3ENNX4K3NSD
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:01:10 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/K6YLZX2HY4U3EE3D5MIXD3ENNX4K3NSD/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On 12/10/26 6:16 PM, William Mantly wrote:
> Hi Srinivas,
> 
Thanks William for reaching out.
> A data point from a retail Glymur machine: ASUS Zenbook A16 (UX3607OA),
> 4x WSA8845 (woofer + tweeter per side), x1e80100 machine driver.
> 
> Without SP, the speaker digital volume limit of 81 (-3 dB) in the machine
> driver is the loudness ceiling. Even with a host-side port of the Windows
> Dolby tuning, the output stays well short of Windows. Raising
> platform_max to 87 gets roughly to Windows level, but needs a software
> bass limiter to avoid low-frequency over-excursion. That's exactly what
> SP should handle properly.
> 
Exactly, I will be spinning a new v6 series hopefully today or early
next week I can test full end-to-end on A16 including the full tplg
changes and share it the details.

--srini
> I'm happy to test the series on this machine, including calibration. Is
> the glymur branch of your linux / audioreach-topology / alsa-ucm-conf
> trees the right base, and does a 4-speaker Glymur retail board need
> anything beyond the CRD DT changes?
> 
> Notes and configs: https://github.com/wmantly/asus-zenbook-a16
> 
> Thanks,
> William

