Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 102DF606A33B
	for <alsa-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:41:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=ctjfvSO6;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QPBnA98f;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SERhrviL
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 820FD60355;
	Fri,  4 Dec 2026 20:41:16 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 820FD60355
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796413286;
	bh=PU7zpSPXtp9xvT0OVKiDZtdHLlEPFps3A8yEXMAY9GM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=ctjfvSO6BKlS3o0hiGCAJOdECTmtoz9CISkWGla2W1X4l60D3WTwaA2U22uXoGGy3
	 oKioerKQnZxQStTsYPam2qfHLDrwdxVclO6CEtQN7VTIMxASWrcgIfv6F72anKSJWg
	 ipF3PS20ClS71qNEAmN9BVr2/9T5VYsGqTr21mX8=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DC92AF8065A; Fri,  4 Dec 2026 20:40:27 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 13E98F80631;
	Fri,  4 Dec 2026 20:40:27 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id F1C4DF80552; Thu,  3 Dec 2026 14:35:10 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796304909;
	b=LyZrXC/7//tIQnzkMX+dOkfQCkbRAgUWweNF7FEkT4HgtuARKuNjkymkUnCIVyCHxR8Y
	 CltAKJSozxR0mO8V8NEj8dzdhPwSoPTkPfnJ9VfO+tzUJ5YTv/xwljTCMhi/pT+7+xq5C
	 RNkhbmXqZBzu49REFs78pBHYOzJzwTtdsQnU5iiX3wCrjVsvW7QRqDcYstBKeTursD11n
	 L9bNhSr8cpqvrNrsFIcmIrwttZplvapFe3EccOVEA1Yz1MizEEgME3wigcPUfFtSd1iVS
	 hX5rySkgW8z5sLFfu94tc12d/fOtNfKBAjmo0SLlQCknFkA7hud8dkoXWv88bcngCwg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796304909;
	h=DKIM-Signature:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:
	 To:From;
	bh=PU7zpSPXtp9xvT0OVKiDZtdHLlEPFps3A8yEXMAY9GM=;
	b=pAKg9dlkTfmA3gbMz+2WcNrd95Wq4cC00viJAwcP4bkcOu/T2NiXk0oChXOE6qherooy
	 WLMrOQhiSbPBeHy838usRv8uCRqOT+DLZd83XmZeS36OmjQjl4tDOMMdMlHJG/SCj1Yod
	 1ZMVD8yajyZ4QVO7HlqGggDvF8OSK64Dim7GwTce1TWrOZ/LB2kAGDY4jvF+rlSYxXkHW
	 KZHzS3MabN5c+4PckyFdUUwLiqkR3NpLD+vyxicKmo2SlEikCnqr28CNwHB70UaqMkdIU
	 Z8F6/1TVpAKCQBUK3mrnX7klVh4KpRETSoj8zxYo2i/Nss6+ooVgaDTcIuPTZfR/t4g==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=QPBnA98f;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=SERhrviL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id DE821F80495
	for <alsa-devel@alsa-project.org>; Thu,  3 Dec 2026 14:35:07 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz DE821F80495
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=QPBnA98f;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=SERhrviL
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3DG5cr3103016
	for <alsa-devel@alsa-project.org>; Thu, 3 Dec 2026 13:35:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TdnEnizgMFNSJ4mGmtmDUBxH6HnoguS6HqpvQA39GIw=; b=QPBnA98fgryErJSt
	+5aeBVYSuZCrfCjp+fCX+L/Ts5KoTfYrVhCvH5sbQTNE2uUkt2v170u+q9holzDT
	Lu+HaWfXJUHJmOouqsjeDxJie/H/2u2bmtcb9PkBIBjWHb6mwc3M8wVXH3VyDzga
	nHPSaQL0pTzImfsyJbjYVq6wa0TZIlAzNMV2OlMXBvWzxCcBT1p/Vau5iffhYi8H
	9rgQD86+cItY2gcZQkUuzDZ3SKOxHw4TtucF1TZBPQsRVe4gmQ8OBqU6XCyATIl1
	uRFb9HpCvRI3F9s7ROEVIqTQQxpAcs0EHFbVazvQqHsyk5uwqkJsnDkGkGimlPjG
	g+oEqA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28ga0sg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Thu, 03 Dec 2026 13:35:04 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f20addba1so2207244885a.1
        for <alsa-devel@alsa-project.org>;
 Thu, 03 Dec 2026 05:35:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304903; x=1796909703;
 darn=alsa-project.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TdnEnizgMFNSJ4mGmtmDUBxH6HnoguS6HqpvQA39GIw=;
        b=SERhrviLzoMV/LZDZBWa2GTkrlB4OR+mnzVLvquaLb406YJbugNw/KK9rPLzQeFvLl
         Q5+y73UawAW0ZtSG/C0yyPWMq8zpW1d3voXsFUrVpI4z3AWGIprBbk+HwlfZBeyDNE6t
         xzjJU8BaUtS9QR2gkRhid7sKNhva58915XCE7UtJPos5pPq3CSNDY54zG1MwYCbp29h+
         PSIrNywQKvqGQ9OKkf0AKFPMPwUNP7WFt1DeCqIg6ZZzhhoFdSTTaZqAuUBtGuIJlq8i
         DLD3ax/v2l/NduJwF6VjgNVw1ioOBwJxBodsaN+8ypSOfBcQ0rZGZTwyJdXIcmMuFqx2
         UPJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304903; x=1796909703;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TdnEnizgMFNSJ4mGmtmDUBxH6HnoguS6HqpvQA39GIw=;
        b=worJT7yoIhrbX+syRM4OaR9gVOitWQeyNCuJlh7y9uZCDPBIT4XretZo9u9lXv8sha
         TvRz3jmNy0AW01nPcWfguWK18aaZlYgxrNhVdMDVBS3SMtbxAI9RiIBctX3RJpdpu9Cq
         /lb/C0nU9w/3GB2PLMyVBYj2sS/5iadFqR1wsBbCWFrOeYCzxnXNw6WbXOMB4HCq+TX7
         M6Ik0oO1mYk0lWRJe/5+/VMbqZb9YF4erpXYk8YuyLnSh4riHS8qwNQ3KlkLfH79DoUX
         LxpvoJ+LhiMxmLjC79GiU2PApJdudNhf1nPleyJH333qQL3plGc2xtA7Ue999Bzw6LkN
         fmYA==
X-Forwarded-Encrypted: i=1;
 AL+hErFZFemI9z4GafhLOYDW+ceDd/miZWcuTHx19QH2RIQ+xqkF1rujDXJFpMgBFLmxM0K9g2u5zMYDcTQh@alsa-project.org
X-Gm-Message-State: APuU4Z+/R67bba+8/jDT2A9DCf2Yop9PP8iXJX9yjDUtnrpAxf8c7HSx
	H+6LgbFs0HDeBZvDAvV7WOZMSMOb79lLixDdh0JroY/kMXLCTypVb06D+WM0R8MCVRGMc10f9wX
	/X8CO2mt3Ny2xEPsjNiCwaDTLyUTO0v3QsvC2iumI6m50zp/UBJoXGhpGquDEDgI1lw==
X-Gm-Gg: AZFdTZdq8BSWZO0HtJ8MFhZfP7p+9hsDsSGNRpauJFGK39AO1tah3M1Awy+9zLafmpL
	fnT7UyU4fi2HDuRZIBVyZ1Er3cJ3maW7QSssE/iCuU6WqtIkVbiErls9ojv5Rzzw5wjzsF9zQts
	Cp+OCGR6M6wNp25eqD8qKMpN3nlGK7/diVosg6WDREhGe/0ijQOo8OXi/OCoicJmcOafFjtxgwC
	bz38VDlCbz1dTujwA3J1ePcoxWsbnEnpTLs3fX0DhewmnYOK/jcpgrR8ARXV9F/czhNO+e8YrHF
	4bsYGmHj2bh64ZMmrMkC37/1Hzo16Fz/zNEWUPRepdy1dhOUqH4MeRSvRkSKhDBjB5YRoFr5uFo
	fd6K//H8VquseoBq6Z6jk66OAK6v2+kWsyvx32ppLgkxknQs5CmrhYi9sSS7XwZz6XMobXq6MoD
	jl
X-Received: by 2002:a05:620a:4692:b0:93e:4e1e:aafc with SMTP id
 af79cd13be357-949ba9a05c6mr8077629685a.36.1796304903458;
        Thu, 03 Dec 2026 05:35:03 -0800 (PST)
X-Received: by 2002:a05:620a:4692:b0:93e:4e1e:aafc with SMTP id
 af79cd13be357-949ba9a05c6mr8077625185a.36.1796304903024;
        Thu, 03 Dec 2026 05:35:03 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id
 5b1f17b1804b1-4bbe005f3e6sm76189465e9.7.2026.12.03.05.35.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:35:02 -0800 (PST)
Message-ID: <67b8c4bb-82f4-4085-ad47-08e40212cf0c@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:35:01 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 24/24] arm64: dts: qcom: x1e78100-t14s: add WSA speaker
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
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261201124753.196748-25-srinivas.kandagatla@oss.qualcomm.com>
 <4d876f7c-7e66-48e6-ad72-8ad858070560@oss.qualcomm.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <4d876f7c-7e66-48e6-ad72-8ad858070560@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: PsIN3W8Ff5VoSYB49H7Fb2XINfQKY5AR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX1suGGg0voina
 bLZ/ZFz0LTizVW3LIgsOtusf3sGsxFAgjB5v50PzM6WIQQGmHdAshrXippyxVabTGkHZeQZ5RGo
 b6jB3eMZwA1D6Br4UpJ5X2IzQbsxT+e7eVNIrK31bUXy24m3I25p4HFejFgnUglxXhbduVjwUgW
 opZRVrwaPSQyQxsFqspviCaiK9BXBhKA6nW1bzZwBLhFU6gAd950ZY1KH/ErWdmoRmtPsY/zFoQ
 Wo9UvNSDBGVxc8fGlZgTCEtl/NdOXoIIR7IT6bOqcIZCh0jyebqwkYrjKhnEgNenECfztRYwH1H
 JpMQ7TOafjS4o7oa5rx8rZXuWrtz5ysvwLK2VNak8bT5P92xA1CXkwfY0U+Yw2UGLojwbFt5GYJ
 Ok8YAeED11Lk9rmTnKflDd49C2FaTlXoYGJmTsFIBdiTpmXgVNpKZyd3E6EtukP8pwQ4KESfIFr
 THeA6QyWLhen/9Br7pw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX80S6Z32KJR+S
 76AfPE4t5WKNky6ScIRzLMqwYlQ+q0+7U8xCMVYAvebFOP2Wi7/uH90BJ1YkH6YPc0syBGgryEo
 +m+fGj3+q3xwYpbglgkbQNn/U54YkZo=
X-Proofpoint-GUID: PsIN3W8Ff5VoSYB49H7Fb2XINfQKY5AR
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b117008 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=qbwID_QRwwrUub8pYvkA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030053
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: PB3RYKUW4RDOHWNQN46DTT2CUOTX5F7H
X-Message-ID-Hash: PB3RYKUW4RDOHWNQN46DTT2CUOTX5F7H
X-Mailman-Approved-At: Fri, 04 Dec 2026 19:40:06 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/PB3RYKUW4RDOHWNQN46DTT2CUOTX5F7H/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On 12/2/26 9:31 AM, Konrad Dybcio wrote:
> On 12/1/26 1:47 PM, Srinivas Kandagatla wrote:
>> Add the V/I sense DAIs of the two WSA8845 speakers, the SoundWire VI
>> ports and the WSA macro VI capture DAI to the WSA Playback link, for
>> speaker protection. The speakers now expose two DAIs, so give them a
>> '#sound-dai-cells' of 1 and address the playback DAI explicitly.
>>
>> The VI sense master ports (10 and 11) are picked up from the VISENSE
>> slot of the per-speaker qcom,port-mapping, which differs from the
>> mahua-t14s Gen 7 layout (12/13).
>>
>> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>> ---
>>  .../qcom/x1e78100-lenovo-thinkpad-t14s.dtsi    | 18 +++++++++++++++---
>>  1 file changed, 15 insertions(+), 3 deletions(-)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
>> index 93c7e3a02041..c5fb20ef9f1c 100644
>> --- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
>> @@ -477,8 +477,20 @@ cpu {
>>  				sound-dai = <&q6apmbedai WSA_CODEC_DMA_RX_0>;
>>  			};
>>  
>> +			/*
>> +			 * WSA SPKR playback-side codec DAIs plus the WSA
>> +			 * speaker-protection VI capture-side DAIs. One MM1
>> +			 * playback open brings up both chains via the
>> +			 * machine driver's multi_direction_codecs flag;
>> +			 * the SP<->SP_VI control link in the tplg handles
>> +			 * the DSP-side pairing.
>> +			 */
> 
> Other DTs didn't get this comment, so I think we could shed
> it from here as well

Will do that.

--srini
> 
> Konrad

