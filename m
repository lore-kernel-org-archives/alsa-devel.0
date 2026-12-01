Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E69606A680
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=rhO6tjG8;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mzlcraqP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lu3moA5l
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id CA153605E9;
	Wed,  2 Dec 2026 12:03:10 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz CA153605E9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209400;
	bh=pjin9Hm5oyD97XXs7D01kJ7uiherRHriYdRzgzQ+LQk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=rhO6tjG8WYsQPLx1oWtpVF2mQPpI66LU6drrD9m1ZIe+x7qAQfaQJ3air//VGmoB+
	 pYC6RybGVE/AtxmIplU03YzkxXwvkwnOa5qCVxWnYw2I/3p/Ogo7l0ifErCAZY4oqe
	 r4xqt9wVww/+q7G5RXYt8LfNikOWlV1GxsyeTrW0=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2FFF1F89F05; Wed,  2 Dec 2026 11:41:40 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id C237EF89F12;
	Wed,  2 Dec 2026 11:41:39 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C588AF80537; Tue,  1 Dec 2026 13:52:41 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796129560;
	b=amfmKQpcZBeyaXCHy/ow8RmncVZpL595jtmNy66Uw3q71bOua2SztSXTzocHpDZzNgf5
	 bUu+gDOSmKumnJCJhMWJoXNUPBRTeguVAvy4SJQOPUY94uxL8f/PXVLCWkur7ZDGvLzoQ
	 fvzrFSpfe7tHECmv5rkE5N/Y88+srez6fbYXPPI8ammRmL6FsZmV+ZW1XMYMxt6u+JM8w
	 rd7PjvCO9Ft62pv6evMYd3zSqR7LIKM2vTE3f5TPqWaskMkYQhBJpLYl+MWHhhlyySrOz
	 bz8pLDmJLvisbj1AJZTxDwhZlUI1Woipq79NAuH70wO1yPSqdoGQXAoI8Iij8aCHfhQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796129560;
	h=DKIM-Signature:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:
	 To:From;
	bh=pjin9Hm5oyD97XXs7D01kJ7uiherRHriYdRzgzQ+LQk=;
	b=LJmAcSQRxUrSmfXAuwUNU+Ec3XZ/kRRy1n5odzFoJumBF6fFrXXkKggISuRIhcvdoUR+
	 vvASuZnTLRZ3PgjUhWIi+geSDjv9fG6pEcnAA06BdoWqs+c2r59fKbH/Vs8mq244ip2+I
	 VcjQKVeAaPwcCr4+SQn+yBQ6GvO1xxX4Ya1ZqCizU05JGj5fKYfYVH6YqxiU3mGh7Bays
	 yySwMo9pGeBYxcmmJZnD21/RPvceOMztTwUKMpEoCfW34+cAAfdbnFFkcNw9tSzZ9OTx0
	 EX7Xlh+LvKgmc1b7vyVEyWMkJaOfr2Wbg3OvQS+uvs+MaKZhpslTL/kRjsMWkQmlTdQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=mzlcraqP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Lu3moA5l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 65A7EF8049C
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 13:52:39 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 65A7EF8049C
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=mzlcraqP;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Lu3moA5l
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1AQ7Oc1722698
	for <alsa-devel@alsa-project.org>; Tue, 1 Dec 2026 12:52:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Dh7NsCb+571A4Fnk0+4TlmgR18HGQMsLI9xbrfwOR34=; b=mzlcraqPhhrH/Wzw
	bhtkxVXUjnKvQLCt0TmLuB3huDdYhXftKy3KqnYc4N62K1rU5PmQthRsKqnZPuEl
	Qp+2i4Y4W4dlK7TXaY+76rqN4y+celRxLLKMs4AEHvfz5ZT26MFukbnv1ge0r7CV
	NAYg7yLaIppLU63eZsOSxgACGX0UbZOyXrhogx7SsSQcvFw9r+UchToNqTkGxOfO
	wDogWBeXBEOkAN+jmXzRGiRUPKEJHoscrX8HZxKkg8f6USuetqJZXCjGcze/F6Ua
	fFJsrSr2/qULYfuc1U/w134bYecTdCIxy6/moYfmi/SIFamZsFS/OsnBZKxFqVy1
	zalbZg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com
 [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadhgav-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Tue, 01 Dec 2026 12:52:37 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id
 ada2fe7eead31-7d2cabc2086so394651137.3
        for <alsa-devel@alsa-project.org>;
 Tue, 01 Dec 2026 04:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129557; x=1796734357;
 darn=alsa-project.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dh7NsCb+571A4Fnk0+4TlmgR18HGQMsLI9xbrfwOR34=;
        b=Lu3moA5lArJkqihkzes7RyvfGYlYh+cUTiyZz80apgjDKiqMkVcohnFeEZ6JJVgRnv
         AOvtfD8bgtLxboySWR62sP5XH1ItWSAKV84ukVbQQJza+s6qzCdoTA/se1G4fW4FRWKU
         6hTTVIIjk0vYG/H7FwQh9D/wcDpJZbWEo9W62SSPmukWUtzOPO4MjnEHRGdhnqc4UpSc
         kVRKWkRUyRbb2q2otMSx8cxlRRniAeEFYYuUt+eeyDLDT9P42m3ea9I2+k7Mrv1HkBqN
         ptXUajvgU56boiK9mSfDWOJbhpOPOJvkxhGnDTHxEgIa5ookmspNnM9RmKfGEAn4pZdT
         zudQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129557; x=1796734357;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dh7NsCb+571A4Fnk0+4TlmgR18HGQMsLI9xbrfwOR34=;
        b=MLzfVgcBttbh/eYmlMgC5sXh63tpBvCJxa3B+Nm5CxW8VLiWqqrM/EJ6N3B5s6Dtcu
         sX3bCmOtbmZrLq+mbGmt79+J4jFK/neHRn52qqUqRGGckRISsflILCu/GM4oyM8PDYXT
         jItz/UhhDbF+kYVdgsdyzmeuQ1ldCHswRoTKXJaHFAm4cZph2i59ecy6/6iohFxel1O1
         Pgvp15VxyKNPfdbHceDQ8pPt3qIgMG/yX6InMVfkb997IODQqy59GnARcBVWQnqJYzjK
         aOzE+UtPg/Ju7C2yY+f0hixh4T5hKDR3eu5uJFQltrF5wP4vVvrWgsOta4yowSEyuRwj
         GcVw==
X-Forwarded-Encrypted: i=1;
 AL+hErH9uB8bG7R4srJliZvo+Yhwz4mTRniqXAI7IXpODPc5FQ6cX4yaRV5EcNOPFNZpUKfzVDVZhxcvFdDd@alsa-project.org
X-Gm-Message-State: APuU4Z8GiJOQJG5FDHg5i7OXOpY8nhODra22MN0/5zQfYuUO2nsk7PAD
	0ncmwD8Yw2RpzU0p/Swk/XZHZPN6oBiDdyaeHE0XcbHN/H8C9RSwOPSqlooJL6/xBgS8Xms5JrK
	JvR0NZ6N+uwqe72C/mVgV7aNMbbK5f6fyXra841JZkffaRQ+O1H5qSYPuyMLDEdNMqw==
X-Gm-Gg: AZFdTZfG4KDSl2JMqTc+h4GOWlkLKTmaiVKNBywcwOtnwdA8RQqRfa5AVjqg5ixLRne
	tkmf1Ifw0oq0tZ7DrM4J0xlEvl8t5HppDex9LiEY1zLi9j2cNcZyeOn1dLXsfMU/TGYL5hvC01b
	FtmcUUnUD3WVXhpU0CTJuMmR/mx3iubJCWm3yuH+F2nXzeEugpA5F9v8HRl8cOgKVZmt+rTsUR9
	8GFed1M4D3be0uYTz8fybnIAy/tCL9UtmxOA0/IoPlPG1JoWs4pwqz3HCq7mi32kunczAs8+0T9
	U2+I9po/INuD7tSvLZnJMsV7ShcDBCiB7BbCFfYfLtEUhQ5WrwXXZTRMNYlKqunrXReznZkCq2l
	5ub9WSGPDof+9J0A4T8jZgJFYe6Yfcy+4LHLp+E6qj7TnXlzkUCIn8mpP1uDT/GIcNxsfoQ==
X-Received: by 2002:a05:6122:553:b0:5e9:2e3c:2f5 with SMTP id
 71dfb90a1353d-5ee8ae12633mr35109507e0c.2.1796129556550;
        Tue, 01 Dec 2026 04:52:36 -0800 (PST)
X-Received: by 2002:a05:6122:553:b0:5e9:2e3c:2f5 with SMTP id
 71dfb90a1353d-5ee8ae12633mr35109486e0c.2.1796129556029;
        Tue, 01 Dec 2026 04:52:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513aea31e4sm1264669766b.39.2026.12.01.04.52.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:52:35 -0800 (PST)
Message-ID: <5a9f6516-fcfa-4dd0-a810-5bd0d31a20a5@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:52:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/7] arm64: dts: qcom: glymur-asus-zenbook-a16: add
 DisplayPort audio DAI links
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        andersson@kernel.org, abel.vesa@linaro.org, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261126183806.172485-7-srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126183806.172485-7-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ynHQX1u3raSS5vXiIYu507Tp5Ou-RzJp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfXy6+yfJI7QX73
 AfZvG6C8wKMICkCgCJtpm5BoiBzrEhGC7JwuEoabr5AHSjEP0ggXBgWrDwXEGyGRThQF2RDe1Ko
 DSB/1J7MEm3Uql5csFLqTT3e+Y/f46eU6lgD97IuSxJ6CXYdjYBaZe8F7gX4cyPsrqywjnibZz5
 OqRb6+N2t2yuotPfhbxwDHz/Jcidy2W7M6+19J7Vohue0ynT+Rzo4nf2ApIuvofs7kL4SzKEBxd
 3EDC1eiM15qzBF/Ed3QPY41rKsB3JzZ+Fed2Y9iCuB73W4ctHPtHtG/TwVq5E5hbu1+4GPzQpC0
 VI2xfzL/M40hpV+EOgGGYTmUgu+YJn8iaYi7FuZnHRu0UoxsTDWjzpF3Kh/TjsD8affqHWpkQ40
 V7mba+MRtmYqEyFzuWdElP8tveFiTt4zJGc0fVHN8GDCm/jxQvTjND4IL0Z1WjIdjHRItNrHtzP
 iKPHSA11W3T+kPx635w==
X-Proofpoint-ORIG-GUID: ynHQX1u3raSS5vXiIYu507Tp5Ou-RzJp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX45GkELArstI+
 /eLx+zObbRQFdE2g4YTrncfsVUaS9HjHRCqjsKb8ElFW9+RzQwWID+CEk19BC8GT7yXZUuCi/q5
 MfGbqPCzJaZqjQ9pedvr8U8W+JMAIiE=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ec315 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=aKY4WPG4Hn56_u6L_AsA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010051
X-MailFrom: konrad.dybcio@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: O4CGUZSPMS2MJTQX4VMLXC3XABYSTZZJ
X-Message-ID-Hash: O4CGUZSPMS2MJTQX4VMLXC3XABYSTZZJ
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:37:23 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/O4CGUZSPMS2MJTQX4VMLXC3XABYSTZZJ/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On 11/26/26 7:38 PM, Srinivas Kandagatla wrote:
> Enable DisplayPort0/1/2 playback DAIs on the ASUS Zenbook A16.  All
> three DP controllers are already enabled on this board.
> 
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> ---
>  .../qcom/glymur-asus-zenbook-a16-ux3607oa.dts | 48 +++++++++++++++++++
>  1 file changed, 48 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
> index ca035f10dc6c..70efda9ba2b2 100644
> --- a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
> +++ b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
> @@ -343,6 +343,54 @@ platform {
>  				sound-dai = <&q6apm>;
>  			};
>  		};
> +
> +		displayport-0-dai-link {

Please keep the entries sorted

Konrad
