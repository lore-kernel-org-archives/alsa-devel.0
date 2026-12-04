Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6A0606A322
	for <alsa-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=cr8kEuQ+;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HkIecbhU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jIyA7uc3
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id B27AD603A7;
	Fri,  4 Dec 2026 20:44:10 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz B27AD603A7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796413460;
	bh=WQzhc75YDwmmjFX73sx2HnUOkVf4oQOZT+rPANG4vOw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=cr8kEuQ+f2SriB+ROrak7K+QWqxQJwcCKtSttpJPXHsjpK2vPInAS8TcY6ocJsSF1
	 KA0/dfM/y8w7Se9NLBjIdmPBB5A3vLvYbABz+E7hK3rCfDTpsK7JHaaA17c4Z5kvyp
	 o426R0V3evbLDUr2W71Y6oL90zwcR1sgbfkWeuZI=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DEB76F80615; Fri,  4 Dec 2026 20:41:14 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 8A37CF80C06;
	Fri,  4 Dec 2026 20:41:14 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 74729F805A0; Fri,  4 Dec 2026 12:31:38 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796383896;
	b=PWredGU/NRur29XZ5pvat2oYsRT72OfvZOMn3OmKFuUbPap++/a2NxCLpw6+O1cq3N1Y
	 TaIPt7HDY5Qa8LNcnLBrDM4AVOd4FP+ZM1BziDfILSv6VNX7sjjmaDBv1mZ8hRm22Y13C
	 D5X3fF1QLPsVLIR9tnsNfOPyKYJyH5xTz7+5PhEbz66z5NhJ0YdeG0WKv9Qa8RjFTxt3L
	 noq0A6Sm1eUfrLPObzGPQFIadSIzU2uUvW0i1VRYbF24ew65tlj3JSsAYbWAypxt6s9O+
	 BHenWllWr6KKb8y+iZK5xM0TSG+7/IOlATfbabGax25AI49EKcy12oxjHA9O1zZYx6w==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796383896;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=WQzhc75YDwmmjFX73sx2HnUOkVf4oQOZT+rPANG4vOw=;
	b=Ettvfo0a2K3vBiJDiD4C0bx5MATw2msheTWjPsut9BWdIS0unpgo78c7atpbq1aP/kju
	 MmvTTF+f56SOGN/1jI6HUZCd+tgTQgvm6DzMynEIq/ERMSSdYGbhu1V9XRDMXET14hunF
	 vSl6M8Pzh632oKhgWTN2LiJvVvTMqj3lLWCWsNVxmpyTHLzWRgRU6lcBKYUx0/+A0SYE+
	 I6hbsIDcaz2HiBYAJdn6ffihS8rjqG9rHg8nzb5p6cayDuyIX0xcIkN06IBFoGBoql4Wj
	 s96tyKQzOXxAof+WKN+AnJUQAI18VsD7ESdwMj7EoSswcz8uXw4xNbddsC/2qb77hSA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=HkIecbhU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=jIyA7uc3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 653BCF80580
	for <alsa-devel@alsa-project.org>; Fri,  4 Dec 2026 12:31:35 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 653BCF80580
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=HkIecbhU;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=jIyA7uc3
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4BICmx2861521
	for <alsa-devel@alsa-project.org>; Fri, 4 Dec 2026 11:31:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=VGMpmYFw4Uf
	nxcucMFcKMjnTRYxX2/t+/qg0TbI8UdM=; b=HkIecbhU9PkdZO8fqHq/elOcAqS
	pcViDkfu10QdRkRhyEKtZVPYqUuCq4s9UH/Hsv0VzO8V/uPmqE9lo6uEiNyVLOd6
	XHniRxuv/j3m63pr6Y3OnigRgzO3vdYla4lOPkW/Ch2tdeR24+BqDhLmVCJqaDcr
	s8ZHiwUybKJb/DV9HhJVYDdWSNHWR3dapWrG2z4rolkJosPbGKFwm2H5zMKDocQ+
	e0e5vOJ6q8dfCntwT+7t1V6fieCvVXCx3JHefHdrhiskhADOsOaj11ATC2vCoc9D
	TKOIXiT+KPU1L5Nnn5m1IBpM3Bh29IiueKSmbJ3fhUNy36YAio+npXZXQhg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qh4rf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 04 Dec 2026 11:31:33 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-9495a1f5e47so78705985a.1
        for <alsa-devel@alsa-project.org>;
 Fri, 04 Dec 2026 03:31:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383893; x=1796988693;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGMpmYFw4UfnxcucMFcKMjnTRYxX2/t+/qg0TbI8UdM=;
        b=jIyA7uc387s1MWWCqnBUhvqaiFqQtBj13r55Q6raiaAjpRKZ3PPFcuj+FbVuEsdlP8
         UrTon9YZiRO1tM7QWbqR+U7hOqIt9vJ4ZUkYQ94TfL8Lxsd5of9vqpCodKtVPumtFDAP
         E9KChjHtZsXhyaNu0eaLdPCBbTfcMmqBrIkLSen1blmLjvVe7256hT6KBR/zlQ88ysbg
         zc8l2Dh35CDOoVHiY2dNV1Qu97yTSP9iO8DU6d1RrgVBHpI30kpgX69h76GBIpM6oexk
         Sm0lSpLp9yIAsNh+CSWn9aoRwr9VQpFsIH2UchZ0B2ZtAsQHZ2fjaY4FTrCB5/YNvlsB
         Do9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383893; x=1796988693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VGMpmYFw4UfnxcucMFcKMjnTRYxX2/t+/qg0TbI8UdM=;
        b=2NclBfL5Yk2kJFdpUg+fjc5UelEiJB7XQLDYhDR85/kaD5UvR/jkiyRsBRzEYD7h3X
         XdcJyc7fPZayeGeIEi5YT1rqdRJi3Pqo74enJI4SLzFSEizgUVFyu1ICheYiJALFaZdH
         NQ/X6GlhcKlPiV1z2QrAt/J78nqegelXpjo7OHSZs1udgEfBcHhuTv8w0MLqt7xGDSKi
         bkjtrJ0p90Dlw/HdYT76IlEeVsskEJvY4Sosiv1QgcHsc3+IvDYA+xjKRxYLOJGTQ7/Y
         lTS250JUGE9l688cGeCpEpPSYU8MRbkcfbgURQa4biMMIZu5POZcFhTZrAzTZgOMpqIl
         8wtA==
X-Forwarded-Encrypted: i=1;
 AL+hErFhF+5DNXRmELxswoXLhmNP0WUkg7v/NgGrElavK4dNkBa5s/FiofMJv+asKbusQr/5AD+LWuH93mGH@alsa-project.org
X-Gm-Message-State: APuU4Z9Qhmrj8MStP+KSysvgWQVd0oVFuXWnGn89R6NhW9pIpJowG/sQ
	Z9Q+IbPrAjQ/w7trCoD2TjejfBnDNroeQVtjgylcyD3SURmRA26k0/egehbQONqcrW7j9p5bQK9
	7fpAgTx8DsM24VILeqtnmsbvKDuMcNW2AbnGqUxi+jBd+aP54J3D0jgTqQr9Pl89dWg==
X-Gm-Gg: AZFdTZerU3esei8fWTKGKo5O6nYmPGvv+gAU9K5EHeKAUevmcKXSu6NPorncFLgnOzh
	TW6DBq9fbUUHt2Pptnt3GFxc6C1blXY+BxnRGGdicbwKGKI64tBDg8ghO+Bs7f1qI6D75B+AY08
	mXlOtYXey+RGmZXM4979cEU4R3WKCnUX+RNfDYipWDMyx6nZ5LaQpKHA4qj4gB6DMVeshg+8VUw
	u7ok0QM/jDh3mMpHsCoja//itlcSiF1eyRW62/L9Kx3cXaaN1tQAoNaqonl6epaLI1SNboJQYq2
	2nr4X0I47wD3I8KeJqWmU18fHbiaUbj+Ub/Q0O+WxZio94tnSDNtDlp9ZhBQBQpdwwibLglUBE6
	ubYMoWS+iOrv8gR4A1lYcaGMFHm+GIsbHJzeiZYdkWDBprIfuuzZMrEvXUD6oPMJv
X-Received: by 2002:a05:620a:4606:b0:949:a254:706a with SMTP id
 af79cd13be357-94a827d7337mr269379485a.14.1796383893242;
        Fri, 04 Dec 2026 03:31:33 -0800 (PST)
X-Received: by 2002:a05:620a:4606:b0:949:a254:706a with SMTP id
 af79cd13be357-94a827d7337mr269372985a.14.1796383892623;
        Fri, 04 Dec 2026 03:31:32 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:31 -0800 (PST)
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
 Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@linaro.org>
Subject: [PATCH v5 07/24] ASoC: codecs: wsa883x: add VI sense capture DAI
Date: Fri,  4 Dec 2026 11:30:43 +0000
Message-ID: <20261204113101.1141644-8-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Cpsq4X4D c=1 sm=1 tr=0 ts=6b12a495 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=KKAkSRfTAAAA:8 a=oWCxSNl6vTUgLWVSTv0A:9 a=NFOGd7dJGGMPyQGDc5-O:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX9FFlEzBERHd6
 RL6malVPvkrYIOY32g0xpaTXa5vM0yjk0u/0bkCn87SCGizmsf5aH7zFocnmgW83H31anedwDDa
 StSLPuXYYStGOx/qchQuDVMSWf+1k9I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX2qkLKqNYTTEd
 0MHu64Ffmjq1JTlVM5VXlF1jqH58fB65cAx+Hqkkk95wR4inzP7gOfZClxA2dLKj19zIcktK5h4
 j+rtHV/73oRCMNrUDehUct0+TacqeIajDsy6Ptr5lXnwADFKqbbf/xz6TvtmMthQ++NlTaqDu3q
 ksEBMZ3cNNN3QUsqmneNtwbs1LCaTOKrAKKRBEen+SkjK1UyiHuL1I1+27GGH80oOZ9jPhismGf
 ZP0+3EkaxzYab87I3xodUX7qMR7hpyu5iB8lMxpdxMV0N2c65RiRZS/vVfF4dn2OnHowhXzLjU1
 FzmTpdpued5Hpk1g26y1fPURZ5oz22h6i1ZQMAPxKGHLinHYIDf7EEwKoGG7v77Qc9hasMOwM3Z
 u5e8v1JG8hz3RhyCfW80VZXqfKgT82Jw6VThHZKf4Wf/LkX2pACvmqlfbByZB72IPGQq9Cuw4Ye
 l8RCnP4ERwhm+GLmWpQ==
X-Proofpoint-GUID: 3blwwMu3VZtPiSzITKAJgCStz1hFPMu_
X-Proofpoint-ORIG-GUID: 3blwwMu3VZtPiSzITKAJgCStz1hFPMu_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 spamscore=0 phishscore=0
 malwarescore=0 adultscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 4UVLGE6QM6E3CBFBR6GJOQCBI6BAW2JP
X-Message-ID-Hash: 4UVLGE6QM6E3CBFBR6GJOQCBI6BAW2JP
X-Mailman-Approved-At: Fri, 04 Dec 2026 19:40:16 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/4UVLGE6QM6E3CBFBR6GJOQCBI6BAW2JP/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The speaker's VISENSE port carries the voltage and current sense data
the ADSP speaker protection VI module needs, but it was described as
a sink port alongside the playback ports and had no DAI, so nothing
could capture from it.

Move VISENSE into the source port mask with its own dpn property,
give it a capture DAI with its own ops and stream runtime, and skip
it when wsa883x_hw_params() builds the playback port list so the two
streams are configured independently.

Each VISENSE frame word carries the voltage sense in its low half
and the current sense in its high half, so this is a two channel
port; a single channel mask would deliver only half the pair to the
DSP. Matches what Qualcomm's own driver uses for both wsa883x and
wsa884x.

Also install a bus_config handler that programs SCP_HOST_CLK_DIV2 on
the next-bank slot: wsa883x needs this to agree with the controller
on the bus clock divider once a VI stream is enabled.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@linaro.org>
---
 sound/soc/codecs/wsa883x.c | 77 +++++++++++++++++++++++++++++++++++---
 1 file changed, 71 insertions(+), 6 deletions(-)

diff --git a/sound/soc/codecs/wsa883x.c b/sound/soc/codecs/wsa883x.c
index 64391d654a08..6de669288d6a 100644
--- a/sound/soc/codecs/wsa883x.c
+++ b/sound/soc/codecs/wsa883x.c
@@ -437,6 +437,8 @@
 #define WSA883X_VERSION_1_0 0
 #define WSA883X_VERSION_1_1 1
 
+#define SWRS_SCP_HOST_CLK_DIV2_CTL_BANK(m)	(0xE0 + 0x10 * (m))
+
 #define WSA883X_MAX_SWR_PORTS   4
 #define WSA883X_RATES (SNDRV_PCM_RATE_8000 | SNDRV_PCM_RATE_16000 |\
 			SNDRV_PCM_RATE_32000 | SNDRV_PCM_RATE_48000 |\
@@ -468,8 +470,11 @@ struct wsa883x_priv {
 	struct regulator *vdd;
 	struct sdw_slave *slave;
 	struct sdw_stream_config sconfig;
+	struct sdw_stream_config vi_sconfig;
 	struct sdw_stream_runtime *sruntime;
+	struct sdw_stream_runtime *vi_sruntime;
 	struct sdw_port_config port_config[WSA883X_MAX_SWR_PORTS];
+	struct sdw_port_config vi_port_config;
 	struct gpio_desc *sd_n;
 	struct reset_control *sd_reset;
 	bool port_prepared[WSA883X_MAX_SWR_PORTS];
@@ -522,7 +527,7 @@ enum {
 static const struct soc_enum wsa_dev_mode_enum =
 	SOC_ENUM_SINGLE_EXT(ARRAY_SIZE(wsa_dev_mode_text), wsa_dev_mode_text);
 
-/* 4 ports */
+/* 3 sink ports, VISENSE is a source port */
 static struct sdw_dpn_prop wsa_sink_dpn_prop[WSA883X_MAX_SWR_PORTS] = {
 	[WSA883X_PORT_DAC] = {
 		.num = WSA883X_PORT_DAC + 1,
@@ -548,14 +553,17 @@ static struct sdw_dpn_prop wsa_sink_dpn_prop[WSA883X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA883X_PORT_VISENSE] = {
+};
+
+static struct sdw_dpn_prop wsa_src_dpn_prop[] = {
+	{
 		.num = WSA883X_PORT_VISENSE + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
 		.max_ch = 2,
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
-	}
+	},
 };
 
 static const struct sdw_port_config wsa883x_pconfig[WSA883X_MAX_SWR_PORTS] = {
@@ -1125,8 +1133,16 @@ static int wsa883x_port_prep(struct sdw_slave *slave,
 	return 0;
 }
 
+static int wsa883x_bus_config(struct sdw_slave *slave,
+			      struct sdw_bus_params *params)
+{
+	sdw_write(slave, SWRS_SCP_HOST_CLK_DIV2_CTL_BANK(params->next_bank), 0x01);
+	return 0;
+}
+
 static const struct sdw_slave_ops wsa883x_slave_ops = {
 	.update_status = wsa883x_update_status,
+	.bus_config = wsa883x_bus_config,
 	.port_prep = wsa883x_port_prep,
 };
 
@@ -1335,6 +1351,25 @@ static const struct snd_soc_component_driver wsa883x_component_drv = {
 	.num_dapm_routes = ARRAY_SIZE(wsa883x_audio_map),
 };
 
+static int wsa883x_vi_hw_params(struct snd_pcm_substream *substream,
+				struct snd_pcm_hw_params *params,
+				struct snd_soc_dai *dai)
+{
+	struct wsa883x_priv *wsa883x = dev_get_drvdata(dai->dev);
+
+	wsa883x->vi_port_config = wsa883x_pconfig[WSA883X_PORT_VISENSE];
+	wsa883x->vi_sconfig.frame_rate = params_rate(params);
+	/* VISENSE carries the V and I sense pair */
+	wsa883x->vi_sconfig.ch_count = 2;
+	wsa883x->vi_sconfig.bps = 1;
+	wsa883x->vi_sconfig.type = SDW_STREAM_PDM;
+	wsa883x->vi_sconfig.direction = SDW_DATA_DIR_TX;
+
+	return sdw_stream_add_slave(wsa883x->slave, &wsa883x->vi_sconfig,
+				    &wsa883x->vi_port_config, 1,
+				    wsa883x->vi_sruntime);
+}
+
 static int wsa883x_hw_params(struct snd_pcm_substream *substream,
 			     struct snd_pcm_hw_params *params,
 			     struct snd_soc_dai *dai)
@@ -1344,6 +1379,9 @@ static int wsa883x_hw_params(struct snd_pcm_substream *substream,
 
 	wsa883x->active_ports = 0;
 	for (i = 0; i < WSA883X_MAX_SWR_PORTS; i++) {
+		/* VISENSE is driven by the separate VI capture DAI */
+		if (i == WSA883X_PORT_VISENSE)
+			continue;
 		if (!wsa883x->port_enable[i])
 			continue;
 
@@ -1363,7 +1401,10 @@ static int wsa883x_hw_free(struct snd_pcm_substream *substream,
 {
 	struct wsa883x_priv *wsa883x = dev_get_drvdata(dai->dev);
 
-	sdw_stream_remove_slave(wsa883x->slave, wsa883x->sruntime);
+	if (substream->stream == SNDRV_PCM_STREAM_CAPTURE)
+		sdw_stream_remove_slave(wsa883x->slave, wsa883x->vi_sruntime);
+	else
+		sdw_stream_remove_slave(wsa883x->slave, wsa883x->sruntime);
 
 	return 0;
 }
@@ -1373,7 +1414,10 @@ static int wsa883x_set_sdw_stream(struct snd_soc_dai *dai,
 {
 	struct wsa883x_priv *wsa883x = dev_get_drvdata(dai->dev);
 
-	wsa883x->sruntime = stream;
+	if (direction == SNDRV_PCM_STREAM_CAPTURE)
+		wsa883x->vi_sruntime = stream;
+	else
+		wsa883x->sruntime = stream;
 
 	return 0;
 }
@@ -1401,6 +1445,12 @@ static int wsa883x_digital_mute(struct snd_soc_dai *dai, int mute, int stream)
 	return 0;
 }
 
+static const struct snd_soc_dai_ops wsa883x_vi_dai_ops = {
+	.hw_params = wsa883x_vi_hw_params,
+	.hw_free = wsa883x_hw_free,
+	.set_stream = wsa883x_set_sdw_stream,
+};
+
 static const struct snd_soc_dai_ops wsa883x_dai_ops = {
 	.hw_params = wsa883x_hw_params,
 	.hw_free = wsa883x_hw_free,
@@ -1423,6 +1473,19 @@ static struct snd_soc_dai_driver wsa883x_dais[] = {
 		},
 		.ops = &wsa883x_dai_ops,
 	},
+	{
+		.name = "VI",
+		.capture = {
+			.stream_name = "VI Capture",
+			.rates = WSA883X_RATES | WSA883X_FRAC_RATES,
+			.formats = WSA883X_FORMATS,
+			.rate_min = 8000,
+			.rate_max = 352800,
+			.channels_min = 1,
+			.channels_max = 2,
+		},
+		.ops = &wsa883x_vi_dai_ops,
+	},
 };
 
 static int wsa883x_get_temp(struct wsa883x_priv *wsa883x, long *temp)
@@ -1636,9 +1699,11 @@ static int wsa883x_probe(struct sdw_slave *pdev,
 					WSA883X_MAX_SWR_PORTS))
 		dev_dbg(dev, "Static Port mapping not specified\n");
 
-	pdev->prop.sink_ports = GENMASK(WSA883X_MAX_SWR_PORTS - 1, 0);
+	pdev->prop.sink_ports = GENMASK(WSA883X_PORT_BOOST, 0);
+	pdev->prop.source_ports = BIT(WSA883X_PORT_VISENSE);
 	pdev->prop.simple_clk_stop_capable = true;
 	pdev->prop.sink_dpn_prop = wsa_sink_dpn_prop;
+	pdev->prop.src_dpn_prop = wsa_src_dpn_prop;
 	pdev->prop.scp_int1_mask = SDW_SCP_INT1_BUS_CLASH | SDW_SCP_INT1_PARITY;
 
 	wsa883x_reset_deassert(wsa883x);
-- 
2.53.0

