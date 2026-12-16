Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE97A606A31D
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=CRJv9cMj;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AZunjbYJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NCXxj6YQ
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 43BE760330;
	Wed, 16 Dec 2026 18:10:25 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 43BE760330
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797441035;
	bh=HvZfO6NhAi/GAbgP5EBie54h/qsaorh1uNzpTesokdg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=CRJv9cMjuLqaZ88Y5T26V8PJvoWQYwgTwPuxpHsnWIVfR0skIuwR3brLnK6M18uwj
	 Hh8FiY9VRFYl79x7rcca7zQPwFzmEMOqBMGsAqXp4ueJ+7jT3ipxw9I4oFksew8HOq
	 P4oXJiCLQJi2plSu/Ob45CHyO0iL8Qp/c2e3ic/o=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 933CFF898F5; Wed, 16 Dec 2026 18:04:29 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 64D7AF89929;
	Wed, 16 Dec 2026 18:04:28 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 0933EF805BA; Wed, 16 Dec 2026 09:04:24 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797408263;
	b=fiESvW3OTqFOLInKRP84X5uIHEhov3pnnBUDBSUtO4T3pdvX1MLkPgl87YR96nmDvqJN
	 +eAjS2ZS5Lti8UwMs1CvRqa7iwAr2lxM2cM00oSeIy2k/hYspMEOQMiy1U5wO4IdVEsTE
	 wqOj5oKJZpl+R4e8V6cqXG9Ypbh5WNSzVe008AWLBJOW/YsnV4bPhSRpbL9ygbi9YoccY
	 8yMJjQHxqclr2mHhIaRjHEbixZRGAYCkzpMtGNX8IC/nrjaOC6G3cQtHxtG+6j1++7J/O
	 SShlJOxH47KwDvlby2JsLIj64CWqfBca682sGVo7ku3+m9mvS2HHpGxXASu0gMcIp3w==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797408263;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=HvZfO6NhAi/GAbgP5EBie54h/qsaorh1uNzpTesokdg=;
	b=kTA4txHqsl9WyKR6XgESznBZXlNIuTTTKh1NLOpX3377EpvDB5Sw9n3K1DLmoqcDETsw
	 4pxsE9fuE1qXa/+0Ti9CI/7Dh2TCBTYPj+CBnzMrC1bK3Tu3u7+HfMJEfa5R+5C1JhTdU
	 4rpjIwKq+2dr1yw8wIGHEEPNTaH781vxld+D8ZSigJ1nHlZIVBazp4ttCda/25NZfgKSl
	 csDKvNlgm5SIsVpVKLB5j42p81O0R4bnWqrpAXHExnSkL4B5zhnO8CPQ78gklEiM0URiA
	 Rd2pyZfH9sU9Yx/M0RTrH3rTbLRZO6c0pwod1rANXOXTG4JaDL4zPf5ZSGLn/BDvgyQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=AZunjbYJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=NCXxj6YQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 1F3D9F8012B
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 09:04:21 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 1F3D9F8012B
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=AZunjbYJ;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=NCXxj6YQ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG83Z7c732715
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:04:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JE6OeoeYruh
	y5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=; b=AZunjbYJmbzOxbG82d5XDFG1Nna
	Sb4ezVmmwqZDNnHNMlgKOJgnZSNQg19E+pabBVcqFTA/Y/wb+aryCK0mFsjlboLk
	+khKaiRfx6I5kxkcYiIa3tYTcNxqq0W3jKsHzeC44mJvIA1QI501R08SGm2lRU20
	9+MpG59wk5UttxJK6m7fWLXMRBRD1C/R0osv6gxFpTeaUJ7z3zkP4Oiz0RCA5pV3
	xj+pUHGOOx/JAoYeO/ZA9QdavQ/B8aeIMPrfkLN3fNTLfZbq2uZ4moVFIlPsh2Cz
	xihF3iQcnArz/0+nkq5vSrM4rOccUT2xlGIY/1ONQf3YnBiOX7a4jzR+1UA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com
 [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjh9dm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:04:19 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id
 ada2fe7eead31-7d2c7428eb2so252499137.2
        for <alsa-devel@alsa-project.org>;
 Wed, 16 Dec 2026 00:04:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408259; x=1798013059;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
        b=NCXxj6YQ7rXkkDhMUBiflctsZONmqWFgIPxvE8woBNSKtl3Cbos9F5rcoBbczwQZA8
         WrbYXhwLv/tYsXgajbSxQDuQNGwX2kgrMgWMB+dyrK0BKbZ4wRBHCzfkPx4SfTrP985j
         /3+xkrkLAQQJxg+XJiitB78UiuIed/4y7Ts1LQUsKb4sw0g8l0UNTgS4d+EX7eMYu3L5
         bdNtZqizsRBomXPxji054bmnoLVpqAdYhGAGq8yYV9Ko1P7U2Rghh7Rz8p8BQFCFD46m
         Sch9aLZ3nRcnRldd0SLDT+YM7QuYNDT31XLX5ykJzJOWMU6i1ImPrKmlI4t59SAl7PNC
         Srlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408259; x=1798013059;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
        b=1CHhNf0lCT+7KW3H+GtxyD+ZtXm46nfmso6qPspXM7MU6eZ12Q+r3V+RHEMZWG25Ox
         bMhiUL7ir8xQhK+0RqFrxlq2noTt30DfFtY5cCexDltu59ETSmbgBr1zRV2jR8xxhFlJ
         1PNuIqWqN9irbhuUJjMk5aZ9PHIquxc5CX9IedT8ut0Bq7LNe4NGdnphNrOkMUX1x7H8
         MMwXRysI8mEZ+YtJapkpJJf61AQZFlmfytOb9mga71UadNdI6mnHlXpCn3ek/RFYeoGw
         f9gwxkk2GK09zP9/1+Lm/rIXJT0wcKwpaZ94zUCsketbcFNpljKYE9lMQC8ITCr88kAE
         jv1g==
X-Forwarded-Encrypted: i=1;
 AL+hErHK4O0LX3Bz2+Mppp3d95jAMNsgTsJfh9hViFeKb9wXRpdxJcoGXRT7Swh6TYYoZT6G3HeMvCtHOZqA@alsa-project.org
X-Gm-Message-State: AB4q+uHCegeuk/8v23CS9q2v0c81kHzN9HAgMeV7vXPRdt88lQZdcEur
	oUMyVoCfKxAeLWUQLFst9aeUdg/Fk4tGyRx90UVWfg7itZk+SiSq0O9lwMxzq9DIaXFdbxyQg28
	xDv8ebCiRPSIOY8V7LQugAXR4I7CDLJYHQrmNzy7RMQHcTMQFLVcfOxQ6WtQp1nvnHE3HGC+y3A
	==
X-Gm-Gg: AZFdTZewYs3mnIbeClC7x8Tv5APbAVGpn3hfjOr40rJAdtFcUEs8Hculx7u8/wCBnML
	i/xNSTV6vjw+UtXai/0uyPiWKB7BHQSwpHKnI3PQxuVQc0UWzwcKShFSMswGQSWYL9HsrAnSqS/
	ZN66N1ac6YtmbF9kAk2lo9koQ+eWltq4/uWTGHhVEzCL5yZaZgI/GM8M0Nwy8tRMCP73soe3SXV
	sWNRtArCcnOD18lUPaWoivwm0po5rXhpHp0pyNzylR0LWK2p/pDgCVrRBZEtVMp+iqIo9kC7Wgq
	mp/kAleg0+5NV43r0EoEIMwdagiqpQ64pdRpuNyijo2YJsnIGIU6V901Xl1/dEfYxK7pDimRqw2
	4m/bk4UB2s+rkIScTP8g4cXgl2ZHcZpbN5PyrLZzQ8O9uynIzuSUpeK1Z/v5HD9QnaUmNAHuq5b
	c=
X-Received: by 2002:a05:6102:290d:b0:7a2:7ccd:280d with SMTP id
 ada2fe7eead31-7dbd02f1c07mr837887137.8.1797408258834;
        Wed, 16 Dec 2026 00:04:18 -0800 (PST)
X-Received: by 2002:a05:6102:290d:b0:7a2:7ccd:280d with SMTP id
 ada2fe7eead31-7dbd02f1c07mr837874137.8.1797408258316;
        Wed, 16 Dec 2026 00:04:18 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:17 -0800 (PST)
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
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v6 23/25] arm64: dts: qcom: glymur-crd: add WSA speaker
 protection VI feedback
Date: Wed, 16 Dec 2026 08:03:21 +0000
Message-ID: <20261216080323.19893-24-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: gUt9VIKj8mNF4gKgYI_V1gJZQjGn0HIv
X-Proofpoint-ORIG-GUID: gUt9VIKj8mNF4gKgYI_V1gJZQjGn0HIv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX51SY8NpFlhPB
 TqWLJsvE+VIqXcwECwt1NvJgU2pTuiDzDA9cUkNMcWqaztnsoYi7RzK7rWt8bKmCrYYJKGI03Nx
 oVwExVPcRNhSQB78pXg79hXUBjh5BQo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXy6ysiDZKQzZc
 o42n73cJJe8aEKG8lTSFsxIpEAm18kAbcolW3S645L/jMinWhhiUs8Jtv1jyIts93FudjacVfo3
 hKu4u3BzpLn1HNK8aFrgrTOtx7wg9AxhVsEvwLYdCx/v52f+utJ9OyRe/3QPxSRmW6zYtAguQAA
 yeJZPLYKm663dVyjS2ptBwMD1MhGXa85vCn0R38U4fmPRUGPSM49DLaVQ6TiJyk20KUgOw8itHn
 /KDzjn33H2imYVbGoMVDlNRZEEAd1m4Yo/NsZRlVC8SSGYpztXed8H0BY8KGkpGsg95ul0rZBJX
 DeKgVkYXaYKq1bCW5Erye5w2OsPYvjnl6FNHtErIrS6q/NTPlaNky4eeijHFM9NmlHhc15FgNu1
 lJAep2KOlUrjLkSZpCi2Z1DHa1h93xFihK1MSofeh7UNeA5i1GR3x2onwPd4jGEOwua9hwJvT5G
 x8WbaOrrA3y2v/TzQMQ==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b224603 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=Iq1yyRatR_DTk_j4oukA:9 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: FGRGLNPQL7XFNHTIBFBIZGQXPBWIIUK6
X-Message-ID-Hash: FGRGLNPQL7XFNHTIBFBIZGQXPBWIIUK6
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:02:58 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/FGRGLNPQL7XFNHTIBFBIZGQXPBWIIUK6/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

Add the V/I sense DAIs of the four WSA8845 speakers, the SoundWire VI
ports and the WSA macro VI capture DAIs to the WSA Playback link, for
speaker protection. The speakers now expose two DAIs, so give them a
'#sound-dai-cells' of 1 and address the playback DAI explicitly.

The playback-side WSA SPKR codec DAIs sit next to the speaker-
protection VI capture-side DAIs on both WSA (left) and WSA2 (right)
buses on the same WSA Playback link. One MM1 playback open brings up
both chains via the machine driver's multi_direction_codecs flag; the
SP<->SP_VI control link in the topology handles the DSP-side pairing.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index 58158b51fe29..93bee2a97e54 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -257,10 +257,16 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&left_woofer>, <&left_tweeter>,
+				sound-dai = <&left_woofer 0>, <&left_tweeter 0>,
 					    <&swr0 0>, <&lpass_wsamacro 0>,
-					    <&right_woofer>, <&right_tweeter>,
-					    <&swr3 0>, <&lpass_wsa2macro 0>;
+					    <&left_woofer 1>, <&left_tweeter 1>,
+					    <&swr0 12>, <&swr0 13>,
+					    <&lpass_wsamacro 2>,
+					    <&right_woofer 0>, <&right_tweeter 0>,
+					    <&swr3 0>, <&lpass_wsa2macro 0>,
+					    <&right_woofer 1>, <&right_tweeter 1>,
+					    <&swr3 12>, <&swr3 13>,
+					    <&lpass_wsa2macro 2>;
 			};
 
 			platform {
@@ -923,7 +929,7 @@ left_woofer: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "WooferLeft";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -935,7 +941,7 @@ left_tweeter: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "TweeterLeft";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -951,7 +957,7 @@ right_woofer: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "WooferRight";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -963,7 +969,7 @@ right_tweeter: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "TweeterRight";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
-- 
2.53.0

