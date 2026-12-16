Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C72B606A682
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:13:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=WHpD8lhi;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k8oQ6UVw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kZd9p+HK
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 833F1602B5;
	Wed, 16 Dec 2026 18:12:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 833F1602B5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797441181;
	bh=ZV8owe7gh3AId/JONkDpwx6ZBvABj14FSZePYGUA9Kk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=WHpD8lhiA3dyAN3T2i7Mud2jJ5kU7hom5zIKCraYtM6BpF+PvZqQPQq4HT5yZnguo
	 YgEvi8E78YvzcOwCkIZHpF2LdIbgAI4TKVc6sFVQ6iRJ11mQeWVNb/uanhtV+r6/ye
	 AcDzVeO1Pnnh3SuEr6BZn8NYC4i0JPpm67X1DcaY=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 61EF0F89971; Wed, 16 Dec 2026 18:04:44 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id C69FEF8997B;
	Wed, 16 Dec 2026 18:04:43 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8CCC4F804B2; Wed, 16 Dec 2026 11:11:34 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797415890;
	b=BOpmLFpigO11ebwbwqd7MT0cX/d7E1O+sUSp9rXJNCivEQ6c9O1Ifi+vO0m3pLypECYY
	 aKe5OVCljdQNNeyFz3EzhNyS5oSvsPJ+b5WOX5YqfItr+fxeYGMtj01dLdeEOF3xn39Y6
	 7WR27xSQfpDltEQTVdxQFiH8HdhOgFjqtyP7HC+qunw8GauSs1VuECfTlfWYY/1anpNJz
	 6hmGfLDngQ2u2bqWHV109RaGyUuqxLJQ5Qw0XDPbY/+Gdi804qlYMWTylkDlPYAzkM9Ri
	 pWD2GS2c8zOj/avLu8E5aMuEAnhv8Qtgimc219qbYphf/bzjQU+jz7i/0n5+9qd/FOQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797415890;
	h=DKIM-Signature:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:
	 To:From;
	bh=ZV8owe7gh3AId/JONkDpwx6ZBvABj14FSZePYGUA9Kk=;
	b=Romm8RWOnyPwlDzaXnhF6DC4jcQYon/ARNR9x1kZr8IQqI6BMYuRTcsC8VpvXZnmeiDl
	 N9hZLJCLLschJrOY92X0hQh5eQIrDu65F6C9gB3xI7zSkIdCe5ewT8PTrAQjAwrLnrFi5
	 IeQimgZDGi9vwJFdg1yK+mptnHLH6vXL6wKLTNKvATkzjk5yAr4lXnZFxaKRW/83BlEIk
	 9Zes9JbuEBniY6dGH149WL+UX+/1bt8stNsAPOp75yHctv9t8T3j7bZ88Y/SP0ScQeIDj
	 B78SSgQqTgm7nqtIZqmVu5CeW6lI/yOCoV82eYu17pzKX6DWU9Uyt5I357OGAN+DR+Q==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=k8oQ6UVw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=kZd9p+HK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 26CE1F8012A
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 11:11:28 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 26CE1F8012A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=k8oQ6UVw;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=kZd9p+HK
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG8BHKK3827993
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 10:11:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2/5bdymiMnpkjA8wqqkcp5blC0SF8ONiEUL4885NFA4=; b=k8oQ6UVw9S+eCZSs
	zXANI/WkDUItDJY968Vy99Zi2OOojC840pAnRHYMawCKAlJUvXPoLlTUC4s8zZcL
	YtdDipnO7CaQvntK83K0zZh6CS45La68aOs+IB5N0fXxnjANZfOiq2T9CxNUM+Ho
	TspyhEJAkVsrUOmdP5cFtf779QXfafhkbSGlnbDYok/M1jr4pi9bWKvg25XQCA/A
	rB7BirbcKvy6HaMd46hdGMSaYIgSDrYxaykwhN2tKQ5yRL1rqaI9oxKSZPUOlv4I
	QiqfAhPugEmgoaDKQeVLvFlqJ6CxwAmnlWxKw/q/Eq2Y/FWNM0mMUk3Q++1WYwZW
	qcDoBg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f3bkp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 10:11:26 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55e7c8ba388so2372821cf.0
        for <alsa-devel@alsa-project.org>;
 Wed, 16 Dec 2026 02:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415885; x=1798020685;
 darn=alsa-project.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2/5bdymiMnpkjA8wqqkcp5blC0SF8ONiEUL4885NFA4=;
        b=kZd9p+HKkBR1d40ib0RgdieXONEhaFkL5Eb33dtqhkue2ELo7V9D0yZ09IcFVPb/Xv
         xvryTKdW3OOlwCqtMDhWcyi85iHzYnjkWElXUIuzvNEOQyVk30SLmMsnwkr3kqkaTfpc
         69tQJA2mjsh62Gqvl45UlV8miFo7Cd4jvvjCJHOVeJRbGZHVkA54h6BR7bhPkGW4AiPS
         FP/H2k9+yaYQbScAaTmv0UiOwFLV40zucWSy/VWqAvg6xRoz6UvMecKAmaDLVoZMxpMC
         AWjeBQfUO2z4aB1Olmqf64KwzgA24zkonIwwYKU/lQsI33zj+i/RNmQoxeEfpISxnVzt
         lGFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415885; x=1798020685;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2/5bdymiMnpkjA8wqqkcp5blC0SF8ONiEUL4885NFA4=;
        b=s6034EUKAfxgetEwJhxzLGs6BQQSI3Azh2TgArs3oUUO89KlCZUIcqfpJsjfsL9eJ4
         39CXCgsi1JXFBuRy+8SmsVLZAEpKPj6FFZi2o1932z7DfyQFKHYYG0EXTQyuxU2XCxFk
         PselmM3w9spY8woAQBUgQpW8J02WgcyhQhfbrwdmiAc4sGoE1CykinbhG5rbleGqfBPJ
         Ew+v99NKdZzvQpQpUV39ApQXIcalcs+TSyxYPTzM4iXYPhy2yX6boc1VdKepgBJYs6fj
         ElDVmzJQIdOCfX/HmIRZuzwmGa/ZYPyzC4HDD4+ISry3HpU0GYm4y0WDFRLUsbEhsSJB
         hmBw==
X-Forwarded-Encrypted: i=1;
 AL+hErHf7qmCiq5GJjA6DorWK8aNvw3MLszcMjJ78TwbzDlDtR3dQ8WEHplLocryzzdnYdC9sVw7hwoEKqzL@alsa-project.org
X-Gm-Message-State: AB4q+uFnQmGzkca0pLkhSDvhlC676hZJCKWmWZt3s7jVPFhFVw3fXH6p
	TxTlrARSl6ugtLSoeh4ycIQb2IgzwfOGTFxkIsnQPQFybZJOdCQ3xE2yjJ5m0LUjoBgXdAP6w2m
	lSbF2vpnokgICmJki2FTy6mYcTRFUGsJ+m/oX0k6BFsY4TfNoF+53iO545d1hApyTKA==
X-Gm-Gg: AZFdTZciuG/5p6DamKrXPVDl1Xn6QlD+iSbgkjz89iT303mVry9Y7JpCDKhzLexWoTN
	yHPfkioRiIyAVVYj4K5n6jBWr2P2iPOm68NC9Sl0WZJ+p9P3lln/hE9gDAspZdlOP6kBwb021NY
	pnKnIzZv5Z+IXikBPMnsmlb8ybrdxDKvkC8zscbqbCbIQ64H6G5TcSiHtcKfslV5phkiafGeHoi
	zvEEnctOJ08pK06ZN/YVO8C7eowh2D84twQ8+fBRmXghOv48vFDc+5MvvXGfng26rjt2sfFt9NN
	zfeZcJ5igvkntboGT/1nTPD8nESzZgI8FNKU9RASqjYzdATWqD22oEc9HsEBqYZlzuB0gtcGBHF
	/NWR9pJvcPgGILxCW6g/MtRd02MqGVnxTOFyq1MH+iEMW6OwlnGYIA7lOHR0kY75AdahpQhnhaG
	6ePIobBg==
X-Received: by 2002:a05:622a:8b17:b0:55c:c4:1f20 with SMTP id
 d75a77b69052e-5603ddde5f6mr38769851cf.4.1797415885121;
        Wed, 16 Dec 2026 02:11:25 -0800 (PST)
X-Received: by 2002:a05:622a:8b17:b0:55c:c4:1f20 with SMTP id
 d75a77b69052e-5603ddde5f6mr38769231cf.4.1797415884529;
        Wed, 16 Dec 2026 02:11:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670ef6cbfsm63867166b.80.2026.12.16.02.11.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:11:23 -0800 (PST)
Message-ID: <2ce79e46-62e0-473a-bc04-726d6c2a59a4@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:11:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 23/25] arm64: dts: qcom: glymur-crd: add WSA speaker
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
 <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-24-srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216080323.19893-24-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: kQQN7z4ufkWzF76GTnSiKctHdXL_rcHQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX+lVda+485Mvx
 KydfoyC7dfv2HBLDmFaFsV2uY/v4nldESKS1nF0Ag56tJLAySQjLJk9Z2R/g+PKUW9teW14mHbA
 1Rr9vy4NTeaorXV0rssRg6I8VYZwRTEvnTULB2P3DqVA58Ee5gyWxU7o5zb+81SQHIMWGwv6VcC
 cmXHi4AN80yYyF8npu5O4yRWFggp2KZxeuY/KYLY101LnGHGTqd3Xj3GV0LyFFBCtnJ5eOhlEhm
 Ol1qhb8Y04vK6Cpb1pWrrv45yodF+ZkUf7xhnepebdoxhFfxhYSuZjn8rlbpW8/KiwX/KCinofx
 m4FJPWpgKzEo+NAdpe9tlalj3DBv4vxfoSL6wBnsOyjPRxK1/1Undj5UEbzE9HdBPhqGqyR4fhT
 EEhH4yPiXcsnOkScKjRD0uQ7zpH7Jk7PpJTRAPvDpUYnUOvdhGU9Cd/FA4HTDdRcahlS3p9zknS
 PqZcfQXY60UFIeXGFJw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX9iLRuwy88W8D
 Jzc2Y4P54IETIT/+iYV4iEDi2g2o/OZ1SwY5PJsu1FvuoSuFSA8CdZCW4/wmtF2sC3CHyz4nUuK
 aAqAUL8YE6szRtF4rRLK0SJjJO6xLS0=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b2263ce cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=S_RkyD8Rk7zy_3mzJ0gA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: kQQN7z4ufkWzF76GTnSiKctHdXL_rcHQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160040
X-MailFrom: konrad.dybcio@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 2AV35K5TXWLHBKLT2V2TVKXSXFN3RTKY
X-Message-ID-Hash: 2AV35K5TXWLHBKLT2V2TVKXSXFN3RTKY
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:02:58 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/2AV35K5TXWLHBKLT2V2TVKXSXFN3RTKY/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On 12/16/26 9:03 AM, Srinivas Kandagatla wrote:
> From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
> 
> Add the V/I sense DAIs of the four WSA8845 speakers, the SoundWire VI
> ports and the WSA macro VI capture DAIs to the WSA Playback link, for
> speaker protection. The speakers now expose two DAIs, so give them a
> '#sound-dai-cells' of 1 and address the playback DAI explicitly.
> 
> The playback-side WSA SPKR codec DAIs sit next to the speaker-
> protection VI capture-side DAIs on both WSA (left) and WSA2 (right)
> buses on the same WSA Playback link. One MM1 playback open brings up
> both chains via the machine driver's multi_direction_codecs flag; the
> SP<->SP_VI control link in the topology handles the DSP-side pairing.
> 
> Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---

Sashiko has 2 concerns for each DT patch

https://sashiko.dev/#/message/20261216080323.19893-24-srinivas.kandagatla%40oss.qualcomm.com

Konrad
