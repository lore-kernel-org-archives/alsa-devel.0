Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F471606A32F
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:36:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=QPFQ0dpC;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GOe0/uRS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NFSkPqP/
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 823E06033A;
	Wed,  2 Dec 2026 11:35:48 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 823E06033A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796207758;
	bh=Zzam0WpRMRxoJl/KOeSoQ86PjtCCmZ47ypcWgABYYQE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=QPFQ0dpCUi5ax4nAh4oxM001vzwpcFpoVYGdlRlviiJ8fwnPRcjh6gTiCHkfz1hhu
	 VlBb5FbLgObzlITVV7eqM4qKRmnknN8ukUj3uZnGLWJ4jZ13l597s1oBhZKGuqawRb
	 Ny/sK9TtIF1tuxM04UE9w8J/yYrPolD2vwROV5AA=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 645DCF80694; Wed,  2 Dec 2026 11:32:23 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id D77B1F80C77;
	Wed,  2 Dec 2026 11:32:22 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 414E7F805A8; Fri, 27 Nov 2026 09:49:16 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1795769353;
	b=lhAB0oM0RBRO6WZRZom5UDrHJ6Eu//XSfcgrxjUKjvVV1QdZaETG5Kwzh28NBLqdcblj
	 cbZzpNQyytEuGB3oq7MBeErgLitaOX20NU4VJPnu0um9AeRnc+LVvqrFe5Mj+/+qinpGg
	 5q7zSpI1vL8rz+ymk/P5Ir5PDu21Pfra4yMWFvkL5plrTwoZYs7C3dnD0A2mktBofokU3
	 zp2ZUVxCzxUjXOx1F+2uMQRiSZweH5fq71pIpmqxn2nwiwciiaS666WihOdw36V2Pzcou
	 iDZiqStVf6yKm11iJAFmRv6VE7osOZOuAC8biA5a9dV7nfepF36P1z1nxBgklalZcyg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1795769353;
	h=DKIM-Signature:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:
	 To:From;
	bh=Zzam0WpRMRxoJl/KOeSoQ86PjtCCmZ47ypcWgABYYQE=;
	b=gA8Mpx0VyLP7bs/MeG+dMHESBqQkkZE2MHu29D0jR/uMOC+z8axEJD73lWlRzRUCbCsp
	 6H9yMi/j2gNrpddLYmJtGEKG6XUddPK4S9zf+x2Ki++3BEvpjOcmLCmsDh/3BiOo6rvYp
	 OMHano1FmVjlneylLuZ9kw7zQano/4b6O6fFo4TJgzVssN4NjTTGwIasp5MlOIKI6bD4D
	 Ns6a9oLcrHQZrlH0BBU8AXQcZDtoigh5iLtWyu4XKsHsYW4N9MFf8JUNLot7xj3eihn3F
	 M2eow+pPqD7gblr7ZYiv7Gdn05jzVotwLK6hF3SRpO5HRiaoGGqXOKj91dc84irxV+Q==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b="GOe0/uRS";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b="NFSkPqP/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 1414CF8024C
	for <alsa-devel@alsa-project.org>; Fri, 27 Nov 2026 09:49:11 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 1414CF8024C
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=GOe0/uRS;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=NFSkPqP/
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AR7HvV23118119
	for <alsa-devel@alsa-project.org>; Fri, 27 Nov 2026 08:49:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uHvTs+HH7bruiV6BQeGrEYCg6+e6jxPYYWTFTxOaZz8=; b=GOe0/uRSkU8GHkm4
	jfY1ctRutj19A+SOZUVmlj7w6bpKHHBs5Ul+CQoIEquKlzW3A5X3C4qF/g+mxVmt
	y+6XU3zuXX1Gw9LME4mZ+dP+eM50S70LnO5vRK9hdXAkcoibfxyi7oiHuZm9s+IA
	+dS2iIak2VcDw5LrJf64jnTzVz9FxAvEVzNOga/MeVrp6OqJwCniLmAoRYhTwk/Y
	KYaZZiV5b160jBOWucV5PMB6hdUAvQ36DDDZK3NV/lhammz91I07v2w4kM4OiEUl
	ax5F19uhiTHB8QtKE2dTt4G1DbnDpMQFXkxLWASYOHpuTJJXHcssKCLhmZRvX+Bk
	CG40BA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j73dh8s0y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 27 Nov 2026 08:49:09 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94960131b4eso514817885a.3
        for <alsa-devel@alsa-project.org>;
 Fri, 27 Nov 2026 00:49:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795769349; x=1796374149;
 darn=alsa-project.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uHvTs+HH7bruiV6BQeGrEYCg6+e6jxPYYWTFTxOaZz8=;
        b=NFSkPqP/7BF4LWSdHP6gK+q1wq+TcqwnQ08pK7t2WcyFxucdUizqIxr+oM+pKTyxX1
         kzFvVr6w6Lp+IFxW9phTG15TvzOEn+mquKsHIdvNo2vwQ0Xyu8THbmpvyO/aMaCFO1wt
         DOn7oKk+koCTBD0bwI0LA+PymKf7A15GhqxwPX92it2veqaLkajXRIkmhlCD1H++cM+g
         L1V1BsuZNG1j4yjF9srgQAW9jIRIZLzmgrhiGcxHzYAEra5mdnO+jzjwaZRnE98PZg/a
         wBgUBiCkCUOWTPFDn8ubMJuMtFQRtxBOh9fTFGySqRvy4KCZaakuzXMkngJtcKmvpweF
         qAGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795769349; x=1796374149;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uHvTs+HH7bruiV6BQeGrEYCg6+e6jxPYYWTFTxOaZz8=;
        b=utjFWHickhNpAmUbA/QC/0fi4JMRe4vGafrwDbHty0Qhg86PCrPc6dkBjgkYOx6CET
         1QCKUh10KqmNplTt+gSjZkmCE/Khr9S0hRnRBkkkO/eJDhC8wGDtgiabNoFSATtMJ7Wl
         NOQclLwQnkss49ANOj8BUI/w7CIwqBnPvcbAwo2aW8j0KWTKMAatnwhjQbsrtMaRHfmn
         34hvsHjSQBSMSIwIB60tX+mGTDdUDxzVwuHtGhUpHKkBEota1GxBBT5SLIpfaS+lnibz
         3CmjvFjQnTdtPJwmqkJgmmY94xSmVKZrUK7t1dzxRnk1gMXpA/mLRuu48zZn0feTHhMg
         QUgA==
X-Forwarded-Encrypted: i=1;
 AL+hErGSSx3K9HKKEe2P6YzG6CUF7DKzjXimRSAYQL2E/IcX2fQzUPRwRkGln1xwyEM0wF8xxZL68Ea09syn@alsa-project.org
X-Gm-Message-State: APuU4Z+nJgnJyXwaytbp2MGeCsA8MvRpxR22cGUuBgJXInMWVoDbjhPq
	AZobtJ0Vuw54zuYFXQoVud1KxH1LbM84JyUSNaW/V3bQRWdKeWpyTnfsl1M2p9ZzwKWuWAeTVOF
	JQPtQToC0zIEsL903up/EnPkn8M36BXbf+GywRHEba1PK6L1f3si7bIsDe+iFhxAWgA==
X-Gm-Gg: AZFdTZdNXrPTOT6WK+y2B9KR4yG4BqsS9seUzsyvC3wLejAwyDp3DOFEN7aP9arzcsh
	uiq+6EyriwibKPnBdhBO97JycLJEfaW9bYo258gfMkRVYHZEq/8aTmmtbJlwPfgOKndeoy8vDsc
	4na9GqMAhkOW3uVDbicimXM4SUQVP/9j3se9NSOK6ulpKrgK1ATLVE71JXeKS4VxCCvDxfZ2uqW
	YQwzyEC5WX5TTFkQ9dLxkKB9WLTEGr8E2DpJ4pf0bUIPZteFPN5FMVyo6LxYU6x5kqp7c+xq5F+
	Dls3Rfit6canIxhSn6vvDm7+5Mcf1rVy4Mwb4YlhypjwoBhK5+ZLtKGMQOm24q8NfbAwKVyRuIZ
	bid5GeRGBk7vimSrdyFeB9r74ZQ0+KQG8tqJICobCLssZm9SDSKM8jiO/QiA1X0nURIlR85Lk86
	KT1w==
X-Received: by 2002:a05:620a:6c17:b0:93f:167e:d990 with SMTP id
 af79cd13be357-949bab3264emr3923740385a.50.1795769348658;
        Fri, 27 Nov 2026 00:49:08 -0800 (PST)
X-Received: by 2002:a05:620a:6c17:b0:93f:167e:d990 with SMTP id
 af79cd13be357-949bab3264emr3923736785a.50.1795769348204;
        Fri, 27 Nov 2026 00:49:08 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id
 5b1f17b1804b1-4bb884911e3sm821554315e9.6.2026.11.27.00.49.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 27 Nov 2026 00:49:07 -0800 (PST)
Message-ID: <d24318db-c2a7-4bd2-9216-1ed5eb90a226@oss.qualcomm.com>
Date: Fri, 27 Nov 2026 08:49:06 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 7/7] arm64: defconfig: enable SDCA class driver and
 WCD9378 codec
To: Krzysztof Kozlowski <krzk@kernel.org>, andersson@kernel.org,
        konrad.dybcio@oss.qualcomm.com, abel.vesa@linaro.org, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261126183806.172485-8-srinivas.kandagatla@oss.qualcomm.com>
 <68d1f55c-ddcf-4081-8111-9773c484ca07@kernel.org>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <68d1f55c-ddcf-4081-8111-9773c484ca07@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI3MDAzNCBTYWx0ZWRfX3NQOnk5PDZ72
 jksQ/vVvLxCKfqT3gl5FKeOQ9zp8U3oqwqyyvaapbxwU90boIwH2T15TMT8anepf0tMdODbr+dr
 HGNUWbzl5Fm5hAfxFRsNonGM5bFqDJOPm6Ve4+Iucog1+XypXucUB90yVeyvb7TaOi4Cnb4ipEg
 c3Uac7jda9pmenCujcBUl+yAroE9S+1NSB1RQgn/PssfTCyE2VhS8PbCKatplMhcUBUqrFAMBg/
 w/31wLeFpRP8j8ShS+yarn4Phw3kyUHBKbF7gp2XzzaUmhGRCHPL6tHS5nTznpD4wTHd/8upMD2
 YucXbx9+4+O/BFJly+O+5fsETH2I++JNvpaMoE1wMXoqhz6aH8ILQ4CnResS1Ufz06r7/5ylKnb
 sH+Bh8Zrhjk9pVgYVChizFEAzzcf/dEfi6XcDmxIV2PD+Xr3eiMg8s2goSJissyQTBtS+c2wmY/
 IFBIoYrZcMpSF8fIf4A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI3MDAzNCBTYWx0ZWRfX/ubNsCrcvhKF
 otTk/kkOFAcNjayHdk0nO2LbVDlm4PqNIlhxWeJiJg1aBagPo/m0MOqH5y4bebiZD3cxWC/KKIm
 MHH/NCvzkvJRvoKyQL1YCCgv7xB+tdI=
X-Authority-Analysis: v=2.4 cv=FfiiV5+6 c=1 sm=1 tr=0 ts=6b094405 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=R3xOvuxQfeku2NNc9hcA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: 8p45FGCMAxN-rEkn7bRGqr9Fzq35_iih
X-Proofpoint-ORIG-GUID: 8p45FGCMAxN-rEkn7bRGqr9Fzq35_iih
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-27_01,2026-11-26_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 clxscore=1015 spamscore=0 impostorscore=0 adultscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611270034
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: FGZD7RFC2P3SLOQCI33DL525S2I2T3LK
X-Message-ID-Hash: FGZD7RFC2P3SLOQCI33DL525S2I2T3LK
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:31:06 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/FGZD7RFC2P3SLOQCI33DL525S2I2T3LK/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On 11/27/26 1:42 AM, Krzysztof Kozlowski wrote:
> On 26/11/2026 19:38, Srinivas Kandagatla wrote:
>> Enable CONFIG_SND_SOC_SDCA, CONFIG_SND_SOC_SDCA_CLASS and
>> CONFIG_SND_SOC_WCD9378_SDCA so Qualcomm Glymur-based laptops have
>> working headset audio out of the box.
> 
> All of them? This is board specific, not SoC, thus please name at least
Yes, this codec using generic sdca class drivers, all the glymur
laptops, like T14s, A16, CRD and other models use this codec for analog
audio.
> few upstream examples.
Sure, WIll add that in next spin.

--srini
> 
> 
> Best regards,
> Krzysztof

