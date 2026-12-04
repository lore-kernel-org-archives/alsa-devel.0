Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A602606A336
	for <alsa-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=StUyk+fL;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JrFQY8Fr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cLknul9f
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 9B29260376;
	Fri,  4 Dec 2026 20:43:00 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 9B29260376
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796413390;
	bh=P5jhd71jsy2x6/tniWZdo/bJV9OQNIhfF+RTj14Lwds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=StUyk+fLhKSMpyjws6WyeMPmrLVeT3vyQ8MDI1PU1S0svItZf46LC724WDyIbtWEp
	 BdsxYbeHIBsXb+rN86rghNGXX/rArOLWKbkL+BFetrZjQB4dK/wt9BWQHRkO89JOaq
	 zi8CR5ggrMoJe5QkVOo5VlG+MJsuDSX5Wy0seqrA=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1A7D7F80743; Fri,  4 Dec 2026 20:40:57 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 5DCECF8073C;
	Fri,  4 Dec 2026 20:40:57 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C8F35F805AA; Fri,  4 Dec 2026 12:31:34 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796383892;
	b=ItN2kazCs/g1HQWGHm0AacrdCHlF0KIMITm4gYsLjXVLB+S2SABIS9HWmL+QqQnAY+ko
	 VhMkSvWQ+rMHcyGUmdpZUQENquZiFqy+YXiUL9uTVxAhgMYBefLLTCp/zyWFkDovmjiwD
	 OER6NYdWPslTS96frn8SnvUuDcHP49B1iWUPjDUIwHBrS2afmuqAdtDqBQwpSkMrxVcuY
	 KhNa7pqtSwT8VGwHD8uKrWcEeTc17msxpm692sC4RMsM/6CgwS0JwX3p1jDj69ZBmACu0
	 6I8jG1pLqetXTbMROdDlCGAwrKANbEAUtsfzod3NcdP5+7jTJZItuc6GbO+EHp1jEQg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796383892;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=P5jhd71jsy2x6/tniWZdo/bJV9OQNIhfF+RTj14Lwds=;
	b=IIrUtauPwdQ9ycf+wlzTiZ9yI1RWLkWPwzg3fbP5fqoRxY2YV9O0xxmsPO7l/93V2zRc
	 jdKoEH3daQiNkqgtsQtsMlRy1sNCt4Vsk/y745zMDFMHd0WJaxLI6R4rvp9u3SL51HN7X
	 OlRaOMiHD2lmk9P9y094LZSDiqXi2rGEMa1Be9HPrMreKIvS3RjiZYH3JWddH+0OnWhtO
	 FnTbnuVGNFDhHSx1C8U22I9KZYXzhqYbezv2blZ4lpBw/QISZy2g5HzO1Q7ffYgdieDx2
	 Hn0oomrLBD5ryyYCHeFxtlx3labasqfjf9xbpHdWUflCbGn3PQo5O/lESfUuwHjuJ+Q==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=JrFQY8Fr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=cLknul9f;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 1756FF8012A
	for <alsa-devel@alsa-project.org>; Fri,  4 Dec 2026 12:31:30 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 1756FF8012A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=JrFQY8Fr;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=cLknul9f
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4BIbTf3558364
	for <alsa-devel@alsa-project.org>; Fri, 4 Dec 2026 11:31:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=RG0zJbh+9j+
	mXN95zty21jJCtT41O4/dmXyEUtcbmsE=; b=JrFQY8FrTIkxSVqmNMyj06a3VLr
	EZCyVlnBHDaCX+ql23+9/tLAxcpZHY4LGcKx+XRM+yrbQXk20gKyzHotgPNL64Qq
	5BQtETikBybNkNeW4kcUDPyHjl93gIKeea6Ke+K1NA6U1EGBYgI5ETYNR8cBW1N7
	OJVt7teMgRNpJT5+1lzQ6ZwL8cw4n1sBPP3d1pCZSIkHLI/fvd5i1Hy3hqHtYPjB
	iDgjJcx4VeLN+fYBPKoTeMn5y58q9ne5D6z+SNiXPX5W3IuEfsHmfhqzE/LJNrmS
	Y6tKpNXFAj3Swkct7esMfw1gTA+Da7gZ2oEG8KRyNf+9hMc5Z2vRFzn7QCg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7s14bg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 04 Dec 2026 11:31:29 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-948d83322f6so117086485a.1
        for <alsa-devel@alsa-project.org>;
 Fri, 04 Dec 2026 03:31:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383889; x=1796988689;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RG0zJbh+9j+mXN95zty21jJCtT41O4/dmXyEUtcbmsE=;
        b=cLknul9fSgALDcuensmxpYiSMT0Pv7pJyT4eCPTlJ6nV56G5rOxb87qzOLX5rvZNzD
         GQMLB8A5qJTuiy9+YoxXC4UKUDMebGUJFDU+td+WvO2AhQDQNwv16fKqNdb8xARSuWSI
         fhWbA86QEJiNMdas4k7Ni6MArvBz6vqX+u43YErJiTt5GXIQK1ZeRfLOH16mOeSa6Bya
         4hNpwGeUzE3Al3I46iU3HGa1rnizJlzqeVhPNnBMeSPFCKpv1G+8YCzI8EjjrOVcoE7Q
         /yex03hA7TdFgmEmkhhlGLdB0+5Nt631Z4pQJdL/bvKRonKhOtaHOaL8+CcStrKWYqC2
         GwvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383889; x=1796988689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RG0zJbh+9j+mXN95zty21jJCtT41O4/dmXyEUtcbmsE=;
        b=webCxix6Tw9y54qyBmhiqm+/gtplGTLI6BUwzaE/KbDi9Z1wlq8/WHsHV+6NYE5MOX
         gbCSe5OsOF9l58zgcuoAcxY4vh45hZqS1lUIBLRc4RyGlPO/VgYHQHuWQWc6b4vzlwan
         oqv9eDYHfxwHLHMgADuXMmYzRZdY1wUxfgumtWjQU/WMcqy9IhXiTk1YG3IgbLLbI3BD
         IZrW0B0E+8KlnTapKu/RS5YG8GJ4dsP1jUdYOjHNOFNXftMNu0IKvrSe4QzsMK7ie4to
         rD8u7HfQBUbCBX0ynh0kzuNl8soWFMSoV3wQa1tram1J2xRgkrvi9Asy/Zs+lyKldifJ
         uSWA==
X-Forwarded-Encrypted: i=1;
 AL+hErG7Zy5b4EyIJP96W/SfZx2oqGuqZZJjjPCgiO8+CSr7MEvYh4o74FFEpVjtHAe6vDAYZ1wjtQD9QPg7@alsa-project.org
X-Gm-Message-State: APuU4Z8y8QlneLbPzSDxzImq9HUpC0wLDnRbHmVGsPCMxIqo2VYnO/Jn
	T2U3vea7lvADu7NhK4ER2QNfOP3/iCSP3VYJh0j7+T/girOO6FZrmJYmZ7ptti7m4Ttxpe7HKJC
	jdXVY2xKLorjnjnUQtZ9O9WDTpg6CiYuHUWp7RyRH6JI63VUhdojyL6s3t9oeePD66g==
X-Gm-Gg: AZFdTZfX8ucaHIF5zd8v0iSh1A2Zr01LRRAzhmll6uYCMWrVHiU6wHuXZ4af4DwkoNC
	gnM7GlYXykyEABJAUwaU3S7I5C+nSLlBsROqlMMLLm1AzOkVmJWsKHbfKWXbGyZu8dlbQO4S3Pp
	+OxBX4y7wKjNzcyiw1S5KFXvsCzKATjHvGdYM247a55Za6YJM1NX42L/NWSxFYiWKqyoL13wb3h
	cBWHF/hh23MMCrbxRmX4WcvPjCznk038hKlW1gdLKpFnIzBggFUjBsjAlDMhN6ImUOKCWAj/dyM
	5d+U42s3ib+AP6iTKKeRSRG5kA0G6crhD+Be9t3VV3M0uzfrycmGqYR293DQ+tr1kog4+zMratL
	aT2Caz8IEsPUR6pXWoI4XZJvfVvBZWTMPE4F3ERDg2wXaGB9teZUNV1ixYXrbOt5m
X-Received: by 2002:a05:620a:404d:b0:949:3066:556a with SMTP id
 af79cd13be357-94a82f3bc02mr239484785a.69.1796383888622;
        Fri, 04 Dec 2026 03:31:28 -0800 (PST)
X-Received: by 2002:a05:620a:404d:b0:949:3066:556a with SMTP id
 af79cd13be357-94a82f3bc02mr239480085a.69.1796383888120;
        Fri, 04 Dec 2026 03:31:28 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:27 -0800 (PST)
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
        Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v5 04/24] ASoC: qcom: sdw: add per-direction stream runtimes
 for multi_direction links
Date: Fri,  4 Dec 2026 11:30:40 +0000
Message-ID: <20261204113101.1141644-5-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXyH82LIGPCbKo
 nTgiB8T9K3/ZUDgbU0Gi2ow/7SrKV+4KsQ0fAnk9PQJRDwTP/dMVC80LMUkUYO/xl+6VFE6MKk+
 X8WqUyZWWBfpkFcQQgPSiOzVZO/0tg5o5T7Ss4WtAQqJqoG7nINYv+MyiyYacKkxAsPyK/OhxVN
 Cgv8xZLSyBz4ut63G+JR4oTfyvsGjogmw0BATiYNQw+QLbTF2TCQEEXdEEa8IB7ED3JSvhQv4pH
 OFSxefAA6ZU/BdV9kagswlc50Ni4PIY4gT937UztWfydXNo91x+TF79PzwNpubCWWeNx58mPzJz
 AdpeJdsqYE2JhN2pPUvjE58wYDQ4wFeq6cjsaHpILEiW7d4vbPDxSoVKjypa+IuUYOslyo4zKmy
 N/4D2SSUhznLFGQftzD8IkK6RuPptBxDEg9vzAbs3jlnnSosUgCme0GzpEad0t6SQy4cN8PABkL
 4/yIzwLJBH8a622c+Nw==
X-Proofpoint-ORIG-GUID: DuSxMet_3aL3f34qHSj0u9f9qZEBHxDD
X-Proofpoint-GUID: DuSxMet_3aL3f34qHSj0u9f9qZEBHxDD
X-Authority-Analysis: v=2.4 cv=AOKPfg2Y c=1 sm=1 tr=0 ts=6b12a491 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=Npvw59_4gY62FyUIyv0A:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXx53b4mn38uxk
 LynlcABRGvqRn1WR8A7H2dBR7OB5NRwMbOq1m3/w24DnsECGu7GLF7g/YanH8WM0111BhlRO5Lt
 XLMPAzYU6qbfQMTzf0fVfZC6xGD+u1E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: Y2QSW3IZ3LRZGN6NWDHZUD3D2BNVXMWF
X-Message-ID-Hash: Y2QSW3IZ3LRZGN6NWDHZUD3D2BNVXMWF
X-Mailman-Approved-At: Fri, 04 Dec 2026 19:40:09 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/Y2QSW3IZ3LRZGN6NWDHZUD3D2BNVXMWF/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

A SoundWire BE link with multi_direction_codecs carries codec DAIs of
both directions, and each direction needs its own sdw_stream_runtime.

Split startup, prepare, hw_free and shutdown into per-direction helpers
and run them for both directions on such links. Stream runtime names
are suffixed with "-Playback" / "-Capture" to keep debug output
unambiguous. A small sdw_find_dir_stream() helper centralises the
"find the stream for this direction" lookup that was previously
open-coded in each callback.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/sdw.c | 237 +++++++++++++++++++++++++++++++++----------
 1 file changed, 183 insertions(+), 54 deletions(-)

diff --git a/sound/soc/qcom/sdw.c b/sound/soc/qcom/sdw.c
index e19adb7c750b..35b35f43d6fe 100644
--- a/sound/soc/qcom/sdw.c
+++ b/sound/soc/qcom/sdw.c
@@ -5,9 +5,55 @@
 #include <dt-bindings/sound/qcom,lpass.h>
 #include <dt-bindings/sound/qcom,q6afe.h>
 #include <linux/module.h>
+#include <linux/slab.h>
 #include <sound/soc.h>
 #include "sdw.h"
 
+static struct sdw_stream_runtime *
+qcom_snd_sdw_alloc_stream(const char *cpu_name, int dir)
+{
+	const char *suffix = (dir == SNDRV_PCM_STREAM_PLAYBACK) ?
+			     "Playback" : "Capture";
+	struct sdw_stream_runtime *sr;
+	char *name;
+
+	name = kasprintf(GFP_KERNEL, "%s-%s", cpu_name, suffix);
+	if (!name)
+		return NULL;
+
+	sr = sdw_alloc_stream(name, SDW_STREAM_PCM);
+	if (!sr) {
+		kfree(name);
+		return NULL;
+	}
+	return sr;
+}
+
+static void qcom_snd_sdw_release_stream(struct sdw_stream_runtime *sr)
+{
+	if (!sr)
+		return;
+	kfree(sr->name);
+	sdw_release_stream(sr);
+}
+
+static struct sdw_stream_runtime *
+sdw_find_dir_stream(struct snd_soc_pcm_runtime *rtd, int dir)
+{
+	struct snd_soc_dai *codec_dai;
+	struct sdw_stream_runtime *sr;
+	int i;
+
+	for_each_rtd_codec_dais(rtd, i, codec_dai) {
+		if (!snd_soc_dai_stream_valid(codec_dai, dir))
+			continue;
+		sr = snd_soc_dai_get_stream(codec_dai, dir);
+		if (!IS_ERR(sr) && sr)
+			return sr;
+	}
+	return NULL;
+}
+
 static bool qcom_snd_is_sdw_dai(int id)
 {
 	switch (id) {
@@ -50,43 +96,42 @@ static bool qcom_snd_is_sdw_dai(int id)
 	return false;
 }
 
-/**
- * qcom_snd_sdw_startup() - Helper to start Soundwire stream for SoC audio card
- * @substream: The PCM substream from audio, as passed to snd_soc_ops->startup()
- *
- * Helper for the SoC audio card (snd_soc_ops->startup()) to allocate and set
- * Soundwire stream runtime to each codec DAI.
- *
- * The shutdown() callback should call sdw_release_stream() on the same
- * sdw_stream_runtime.
- *
- * Return: 0 or errno
+/*
+ * Allocate a stream runtime for one direction and set it on the codec DAIs
+ * of that direction.
  */
-int qcom_snd_sdw_startup(struct snd_pcm_substream *substream)
+static int qcom_snd_sdw_setup_dir(struct snd_soc_pcm_runtime *rtd, int dir)
 {
-	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
-	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
-	u32 rx_ch[SDW_MAX_PORTS], tx_ch[SDW_MAX_PORTS];
+	const char *cpu_name = snd_soc_rtd_to_cpu(rtd, 0)->name;
 	struct sdw_stream_runtime *sruntime;
 	struct snd_soc_dai *codec_dai;
+	u32 rx_ch[SDW_MAX_PORTS], tx_ch[SDW_MAX_PORTS];
 	u32 rx_ch_cnt = 0, tx_ch_cnt = 0;
 	int ret, i, j;
+	bool used = false;
 
-	if (!qcom_snd_is_sdw_dai(cpu_dai->id))
+	for_each_rtd_codec_dais(rtd, i, codec_dai) {
+		if (snd_soc_dai_stream_valid(codec_dai, dir)) {
+			used = true;
+			break;
+		}
+	}
+	if (!used)
 		return 0;
 
-	sruntime = sdw_alloc_stream(cpu_dai->name, SDW_STREAM_PCM);
+	sruntime = qcom_snd_sdw_alloc_stream(cpu_name, dir);
 	if (!sruntime)
 		return -ENOMEM;
 
 	for_each_rtd_codec_dais(rtd, i, codec_dai) {
-		ret = snd_soc_dai_set_stream(codec_dai, sruntime,
-					     substream->stream);
+		if (!snd_soc_dai_stream_valid(codec_dai, dir))
+			continue;
+
+		ret = snd_soc_dai_set_stream(codec_dai, sruntime, dir);
 		if (ret < 0 && ret != -ENOTSUPP) {
 			dev_err(rtd->dev, "Failed to set sdw stream on %s\n", codec_dai->name);
-			goto err_set_stream;
+			goto err;
 		} else if (ret == -ENOTSUPP) {
-			/* Ignore unsupported */
 			continue;
 		}
 
@@ -94,59 +139,108 @@ int qcom_snd_sdw_startup(struct snd_pcm_substream *substream)
 						  &rx_ch_cnt, rx_ch);
 		if (ret != 0 && ret != -ENOTSUPP) {
 			dev_err(rtd->dev, "Failed to get codec chan map %s\n", codec_dai->name);
-			goto err_set_stream;
-		} else if (ret == -ENOTSUPP) {
-			/* Ignore unsupported */
-			continue;
+			goto err;
 		}
 	}
 
-	switch (cpu_dai->id) {
+	switch (snd_soc_rtd_to_cpu(rtd, 0)->id) {
 	case RX_CODEC_DMA_RX_0:
 	case TX_CODEC_DMA_TX_3:
 		if (tx_ch_cnt || rx_ch_cnt) {
 			for_each_rtd_codec_dais(rtd, j, codec_dai) {
+				if (!snd_soc_dai_stream_valid(codec_dai, dir))
+					continue;
 				ret = snd_soc_dai_set_channel_map(codec_dai,
 								  tx_ch_cnt, tx_ch,
 								  rx_ch_cnt, rx_ch);
 				if (ret != 0 && ret != -ENOTSUPP)
-					goto err_set_stream;
+					goto err;
 			}
 		}
 	}
 
 	return 0;
-
-err_set_stream:
-	sdw_release_stream(sruntime);
-
+err:
+	qcom_snd_sdw_release_stream(sruntime);
 	return ret;
 }
-EXPORT_SYMBOL_GPL(qcom_snd_sdw_startup);
 
-int qcom_snd_sdw_prepare(struct snd_pcm_substream *substream,
-			 bool *stream_prepared)
+/**
+ * qcom_snd_sdw_startup() - Helper to start Soundwire stream for SoC audio card
+ * @substream: The PCM substream from audio, as passed to snd_soc_ops->startup()
+ *
+ * Helper for the SoC audio card (snd_soc_ops->startup()) to allocate and set
+ * Soundwire stream runtime to each codec DAI.
+ *
+ * The shutdown() callback should call sdw_release_stream() on the same
+ * sdw_stream_runtime.
+ *
+ * Return: 0 or errno
+ */
+int qcom_snd_sdw_startup(struct snd_pcm_substream *substream)
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
-	struct sdw_stream_runtime *sruntime;
 	int ret;
 
-
 	if (!qcom_snd_is_sdw_dai(cpu_dai->id))
 		return 0;
 
-	sruntime = qcom_snd_sdw_get_stream(substream);
-	if (!sruntime)
-		return 0;
+	ret = qcom_snd_sdw_setup_dir(rtd, substream->stream);
+	if (ret)
+		return ret;
 
-	if (*stream_prepared)
+	/* Also set up the stream of the other direction on such links */
+	if (rtd->dai_link->multi_direction_codecs) {
+		ret = qcom_snd_sdw_setup_dir(rtd, substream->stream ^ 1);
+		if (ret) {
+			struct sdw_stream_runtime *sr;
+
+			sr = sdw_find_dir_stream(rtd, substream->stream);
+			qcom_snd_sdw_release_stream(sr);
+			return ret;
+		}
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(qcom_snd_sdw_startup);
+
+/* Prepare+enable the SDW stream for one direction. */
+static int qcom_snd_sdw_prepare_dir(struct snd_soc_pcm_runtime *rtd, int dir)
+{
+	struct sdw_stream_runtime *sruntime;
+	int ret;
+
+	sruntime = sdw_find_dir_stream(rtd, dir);
+	if (!sruntime)
 		return 0;
 
 	ret = sdw_prepare_stream(sruntime);
 	if (ret)
 		return ret;
 
+	ret = sdw_enable_stream(sruntime);
+	if (ret) {
+		sdw_deprepare_stream(sruntime);
+		return ret;
+	}
+	return 0;
+}
+
+int qcom_snd_sdw_prepare(struct snd_pcm_substream *substream,
+			 bool *stream_prepared)
+{
+	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
+	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
+	int ret;
+
+	if (!qcom_snd_is_sdw_dai(cpu_dai->id))
+		return 0;
+
+	if (*stream_prepared)
+		return 0;
+
 	/**
 	 * NOTE: there is a strict hw requirement about the ordering of port
 	 * enables and actual WSA881x PA enable. PA enable should only happen
@@ -154,15 +248,32 @@ int qcom_snd_sdw_prepare(struct snd_pcm_substream *substream,
 	 * accumulated resulting in Click/Pop Noise
 	 * PA enable/mute are handled as part of codec DAPM and digital mute.
 	 */
-
-	ret = sdw_enable_stream(sruntime);
-	if (ret) {
-		sdw_deprepare_stream(sruntime);
+	ret = qcom_snd_sdw_prepare_dir(rtd, substream->stream);
+	if (ret)
 		return ret;
+
+	if (rtd->dai_link->multi_direction_codecs) {
+		struct sdw_stream_runtime *sr_opp =
+			sdw_find_dir_stream(rtd, substream->stream ^ 1);
+
+		/* Skip if no slave registered at hw_params (e.g. VI off) */
+		if (sr_opp && sr_opp->state != SDW_STREAM_ALLOCATED) {
+			ret = qcom_snd_sdw_prepare_dir(rtd,
+						       substream->stream ^ 1);
+			if (ret) {
+				struct sdw_stream_runtime *sr =
+					sdw_find_dir_stream(rtd, substream->stream);
+				if (sr) {
+					sdw_disable_stream(sr);
+					sdw_deprepare_stream(sr);
+				}
+				return ret;
+			}
+		}
 	}
-	*stream_prepared  = true;
 
-	return ret;
+	*stream_prepared = true;
+	return 0;
 }
 EXPORT_SYMBOL_GPL(qcom_snd_sdw_prepare);
 
@@ -188,9 +299,16 @@ EXPORT_SYMBOL_GPL(qcom_snd_sdw_get_stream);
 
 void qcom_snd_sdw_shutdown(struct snd_pcm_substream *substream)
 {
-	struct sdw_stream_runtime *sruntime = qcom_snd_sdw_get_stream(substream);
+	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
+
+	qcom_snd_sdw_release_stream(sdw_find_dir_stream(rtd, substream->stream));
 
-	sdw_release_stream(sruntime);
+	if (rtd->dai_link->multi_direction_codecs) {
+		struct sdw_stream_runtime *sr;
+
+		sr = sdw_find_dir_stream(rtd, substream->stream ^ 1);
+		qcom_snd_sdw_release_stream(sr);
+	}
 }
 EXPORT_SYMBOL_GPL(qcom_snd_sdw_shutdown);
 
@@ -198,18 +316,29 @@ int qcom_snd_sdw_hw_free(struct snd_pcm_substream *substream, bool *stream_prepa
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
-	struct sdw_stream_runtime *sruntime;
+	struct sdw_stream_runtime *sr;
 
 	if (!qcom_snd_is_sdw_dai(cpu_dai->id))
 		return 0;
 
-	sruntime = qcom_snd_sdw_get_stream(substream);
-	if (sruntime && *stream_prepared) {
-		sdw_disable_stream(sruntime);
-		sdw_deprepare_stream(sruntime);
-		*stream_prepared = false;
+	if (!*stream_prepared)
+		return 0;
+
+	sr = sdw_find_dir_stream(rtd, substream->stream);
+	if (sr) {
+		sdw_disable_stream(sr);
+		sdw_deprepare_stream(sr);
+	}
+
+	if (rtd->dai_link->multi_direction_codecs) {
+		sr = sdw_find_dir_stream(rtd, substream->stream ^ 1);
+		if (sr && sr->state != SDW_STREAM_ALLOCATED) {
+			sdw_disable_stream(sr);
+			sdw_deprepare_stream(sr);
+		}
 	}
 
+	*stream_prepared = false;
 	return 0;
 }
 EXPORT_SYMBOL_GPL(qcom_snd_sdw_hw_free);
-- 
2.53.0

