Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A86F606A322
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=Ce8JUIW3;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ePNuGoN/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QXKPwbZO
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 5AA7960672;
	Wed,  2 Dec 2026 11:57:10 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 5AA7960672
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209040;
	bh=WQzhc75YDwmmjFX73sx2HnUOkVf4oQOZT+rPANG4vOw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=Ce8JUIW3CoMLu/1n4WbT+EpKRdeAVMu36aEJ49UFTrRN4RmyvJYC4ZKL4d0rId3es
	 w7QruFu35EZ0o4BO3uauGb7EIb9E5e5VibNqmOA9lyu63BEFlH3mRTt1/vpdEq3NC1
	 iFdFZH2xW2zu4Us8keq9VL0iMqtBxHAjNERs3Juo=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C107EF89D1D; Wed,  2 Dec 2026 11:39:55 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 7FDDDF89D12;
	Wed,  2 Dec 2026 11:39:55 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 93CAEF805D2; Tue,  1 Dec 2026 13:48:22 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796129301;
	b=iXYT668v2sLjyMp3WG1k5AlJ1V2/Z/h7DpBerMiovAlN/r4grB4TCElLw0YYxpvk2UGB
	 U3ktfhQWXTasdoYhBJMR8lLoxWU4Ez6Iy1o+I74q2vxKxAlVL41E1I0NOSB1OwHs6BjJ8
	 SOUZe6+hhSKAkJtKU083Qu/bDYViKr67tVvA8Aqo9MJoErmHXs2fDJ36Uw38fCVzhPLh2
	 9q9D/PqZS6HjGb88PBy6uAxq8W/JiwU0UMx9HZNBiCU2xdwhL3AyHNpyfQpjqbTYF8AT7
	 usm0E4knaVKnCQtEhNKzuUGX1yXfctZc1Aj1fKDDyoGvqeZfGh71f6K8d0NuQhhehHQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796129301;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=WQzhc75YDwmmjFX73sx2HnUOkVf4oQOZT+rPANG4vOw=;
	b=jAehVxW1HCaJzHfy1fNhkgrlUltVtj0DvhHKxFv675hE9jMwazel2lS0PAodp7TXYwBv
	 4jS5tusq7QB4SH06CCj0rndlV8z8TsVA79r6ZQMX8d+oPt14otWp3MNrMBFW57fp9RbQK
	 xWpVY/J1LWOLqvq4VQEMkZoJgn+jTKDGmXXRc1TXcaC4zCRni3riqo7cvzChfG97b3374
	 uobNCjGyPEVgFhNRfqdMK57ItCBK6kYtU+AGduEQYX8nkNACbxnHaDaIfj1OJOH8c3R6O
	 zP/IOac+PDG2KlvbYguxIGxZsMk9VET1nc0evcmeLxDTqwxAgy+UsF5rr4cUHu5f2/A==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b="ePNuGoN/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=QXKPwbZO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id BEF5BF805C8
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 13:48:19 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz BEF5BF805C8
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=ePNuGoN/;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=QXKPwbZO
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1AQAhU3856967
	for <alsa-devel@alsa-project.org>; Tue, 1 Dec 2026 12:48:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=VGMpmYFw4Uf
	nxcucMFcKMjnTRYxX2/t+/qg0TbI8UdM=; b=ePNuGoN/YgMzHrM2fzJBmCGRgWw
	PQcus4uL/XfT6B8xvuZImF3DwLm3zfor8GiotAGsFwKsMxee0WKo633EooM9eAIx
	0wEU0T2GOCUXQ0J+NhVchyj+T3q2jIN//a4eBeIFIMXDzsNVm1Pryz/lPfegPEnQ
	A84Eialw5Kn2FdeqSvEH7o+tDWHoCHaxCIKhmzD11xe9a0dEiZgn0ZqayKtHJJWR
	OjTncIoWMe7c1lHFXRfoKXqnUvtv+8GU0UaICvDcBhVyS71Ird3cR1D4HaZLppvX
	j+qKE1t2nHnsmrH3TNWjMXofb2XO270Zuz207LN+OnNa+IgNpcOXc+Cf3GA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng14hn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Tue, 01 Dec 2026 12:48:17 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-93f6f4fe531so1779683485a.0
        for <alsa-devel@alsa-project.org>;
 Tue, 01 Dec 2026 04:48:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129297; x=1796734097;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGMpmYFw4UfnxcucMFcKMjnTRYxX2/t+/qg0TbI8UdM=;
        b=QXKPwbZO25m44PQYKxO5m0d8CUmJF/DwP+AIUHnqJEYctqhcjZVRyat3uTEyFlwoqY
         ExXSxMDQiRVfgDfJoEtyjyTkWydvz42h021ady7pS/hSFP1qpBSgRP4Jbj5F48CePyLT
         e2K5E1ivFGoHPNs+GTEiFzhP/K0ODmxYhgcf0PBy4dlQkZ45GoRLNSs+WZwcmL1s1T5r
         H5yKqNQq/01zE8NNj/tdOVJ3HTchn3Jwq3ehM/E/Sra5LCoUNhgUQTgdQLjCQBiGvrKK
         v9t0jefA6tf6aS91LDTXMaREuWnPgDIVY3BfX7yYLzhQ7O7/4yBC2TWMCFBFVYt6iBYS
         i5LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129297; x=1796734097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VGMpmYFw4UfnxcucMFcKMjnTRYxX2/t+/qg0TbI8UdM=;
        b=JkL/o0qQyr/cAt+PsggVOoTx41niCF8G1L5RKwxBQ3pSMaK//IlUcIBmRxA7zlghYQ
         D/gqMBix3zpZfP7y2uGdzaCrtgITy/ygqoW6doklnKvgTymqQgAHb1pCGSjXONpDLCKH
         7I+lfYMjUbCODwTF6hvc8WouFU4rNf2U6Gvsl0xuKasoqfaa2vMtUUX/LBNQL2jrD2I/
         oNLwtc74hiN4yDrkcBLYLdrv/CHjL7AYf+5EfOJvnxK8r/NV3Gij2iWeiXBz/p05MYpO
         LOVXCj2DI9HX80Gc/zWbFhwiAOrBw3rLniR650HfaRExyEYYD6zEZmWvF8hP33y1SujT
         A5/g==
X-Forwarded-Encrypted: i=1;
 AL+hErHZViLm7t7Ght5vxa6+QCyCHZjaZrBLyHUcOlXimUq7Cxn6BgpSN2AzmqgeAONJsxw74k9BroV6GaqO@alsa-project.org
X-Gm-Message-State: APuU4Z8CRWjDL6Q1bFGWDLxaskYB8yE5MUfs4m+ZwTUJC3+vUhtnn+EW
	Gcmq7scu7zkxSznTNqEYaNs0RDUWN1wsQKnfwboO2LBriiDgTLe42TeIQHZ8c7VjMnoSZkzarvE
	BTNWyaFH1r+7hKK9ni2DnUZus7rE6yqFKxEld3io5UURpMJjq4A+RJjP4vDCSFF2jXA==
X-Gm-Gg: AZFdTZfOaHZ25j8JS3H+Pdpbf/7vmN1yoUSYsyIpHLPCsbitxjTpHSLElOOIpKyhRNJ
	cE0J4wqSk8CYcHLhRLuUtYh0oDRaFal0phQbVUxfExrc1xWiyyUOEg6SUB64RYrX+zUY6Sb4VuI
	l+o8JH1V7wliTnUIjx68zJCYE0bMUvMoe28nuAVkWNRaXfbxb2vBcXhUSU+sUZGbhp801Kq5OBk
	XLF4TF/8qmJjsQoQNOjdBpoooaf+Rwsn2XPacS+S0uPH9AMTxH+iz46buycyL5l87Bboe1cLFog
	/2FUMXjjVmElrDgc9sRpJ+TVfAPXGT5peBB21aiGZOUD/Hi5bd0wCtJ0J+xsxu9YYaYNZ61na4z
	sI3qbd/JW5fuYTSxT2TepdnBabRTUgi5Cr2BxPQydH66+psWqmqZErgXMbahEgvsp
X-Received: by 2002:a05:620a:17aa:b0:939:6de9:4cff with SMTP id
 af79cd13be357-949ba9b7e4emr6928916285a.45.1796129296625;
        Tue, 01 Dec 2026 04:48:16 -0800 (PST)
X-Received: by 2002:a05:620a:17aa:b0:939:6de9:4cff with SMTP id
 af79cd13be357-949ba9b7e4emr6928910585a.45.1796129296162;
        Tue, 01 Dec 2026 04:48:16 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:15 -0800 (PST)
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
Subject: [PATCH v4 07/24] ASoC: codecs: wsa883x: add VI sense capture DAI
Date: Tue,  1 Dec 2026 12:47:36 +0000
Message-ID: <20261201124753.196748-8-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: _ZhW0RFcd7pr7A2ZbZELOMxOq4ND4rFw
X-Proofpoint-GUID: _ZhW0RFcd7pr7A2ZbZELOMxOq4ND4rFw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXwvqSzRbTh6w2
 DTSaWQGAKdXVAocvgWW993ctgs5YHPw1DAZcz3bLn1QEwlZi+OQGFhVV3txI9MCLkcFkteRHzhD
 fFHcD21HA/Z9xcAO0zLBCE6YtrhCbEl+9/YP/VB1SrvLV5WSrpNO4Mhu3c1cB2V0Yr1C2BmcD8A
 KONOmZVYWTGQ1TKPPAt4tinQpZqjLfsue2iXmELNFYLIyn1ah/NJruPaKMEx/hgL24WjXwp3NjG
 L29MeikN5DmxWIS29hkPWeZULm0lP8gKWvI5IdfBn4eQjF8CGk+KHC7CQoPqwkj9k1cdSz9MGzk
 dKZ14g9kBWR2vMHslM915NVTXlgW0aoDFbPizeyEP9DcyvBD075f1a/PtSzJt4qcfuyD3UNG9f7
 mDn9USmTf3Gh0GulJsu3u4n7eyrDCq/+ssqayGPjYiGErRXXUYzCjGhuYbkBrUBwSFsBKgNlC1c
 qzsot+C/fGozG1p1XmQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXwjQTZQ/lNtXF
 AhDGxEqZKNBY2fxdg760ieYK91WFrobN0S5wKl6mzKl9/Ol+aO72E5B5PGiYMQzakxhHtMtaF+V
 tZq21+VF+d0f+0IeYj85L2RG2PQ77Qg=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ec211 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=KKAkSRfTAAAA:8 a=oWCxSNl6vTUgLWVSTv0A:9 a=IoWCM6iH3mJn3m4BftBB:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: BWFKX6E4QVYR6CDRNBGEDZQTU2FLNGYD
X-Message-ID-Hash: BWFKX6E4QVYR6CDRNBGEDZQTU2FLNGYD
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:36:19 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/BWFKX6E4QVYR6CDRNBGEDZQTU2FLNGYD/>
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

