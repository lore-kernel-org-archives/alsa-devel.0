Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F9D6606A682
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:46:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=aDGIY36I;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fvRqttqR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jsiVHLQi
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 99EF1603CA;
	Wed,  2 Dec 2026 11:45:52 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 99EF1603CA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208362;
	bh=WQzhc75YDwmmjFX73sx2HnUOkVf4oQOZT+rPANG4vOw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=aDGIY36ImSbwPaAUQHQ+uj+LdBY5lI1Hw3pxgy1fhS2lBf0ZD+uZux240QxdTwcFH
	 NSX8CmEXMrVhfyVOw13X1TzfrmAaOIcxU5VByHcQHkubRB2kDVZ+gglIR0VAwB4tnF
	 vhyTEll5arUoLDxzmG+OUpDocRLjatd63Wh/egic=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D4BB8F89975; Wed,  2 Dec 2026 11:36:17 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 3702AF89972;
	Wed,  2 Dec 2026 11:36:17 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5E0ACF8025F; Mon, 30 Nov 2026 22:23:31 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796073807;
	b=PMyXyu4K/w2tVJqQSmMKUOJSUBvH1xEncCqpThWx1aqU9MZ4tn5rWPYuHM/RRYX1a0Y8
	 TXxhiRCnAxsU6/5r7DhTQXTgcac4iebOoZL0i1ESx5RiSEerJofG70PbqGn7Vlkt8KBNy
	 IZ7l3cMqWBe8ckbzEQs8YuS/gPvFeTXOlAnZ0mtC6P7KEunr1SPhi4PjkI+TsWPh5a77h
	 r2iiO9zM6d27aKkowiWouhL4wZ6Dn0aqphBng1xwVJt07cn8YhfY/jPQjNwEbQVLzNKSJ
	 T9A0ab4sLneyicg9CAI7f6WL3dYKW5fv5bDQ1CMYrDQ3RsjIkhNRkgqs1tCd7icCZVg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796073807;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=WQzhc75YDwmmjFX73sx2HnUOkVf4oQOZT+rPANG4vOw=;
	b=dF/MAQktAi1AgtyO4Ag15cC5QYVPc/5Jwk+CSboCgA4+6g3kW9DVjXpP6nZTE9/+HSVv
	 QA5GkJoxz1lIp4hc0DHoirYd65YL12l5PmdnCWCk6v7K3IPPE7cGHLr08HPCOS6NWlDnP
	 io3+kGyQZ53BIh2N95rC1mpg+jeCDZpr28s5hxuEKcnXZxgtn2Wms2/LOmA1mQb4Mm2wg
	 JKKt7wLaNaO8MVhuLQru2Dt4SAUzdXkvEAIczGq9odjdMG6ptdK7RHvw7vF/JSsy+db+o
	 9sxLRBLRfGcywk/ngmbUG+TttPHlDN420KfsA4Em3X5Zzw4Aay8jvpXdUrdcc8OMR5g==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=fvRqttqR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=jsiVHLQi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 76678F804D6
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 22:23:25 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 76678F804D6
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=fvRqttqR;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=jsiVHLQi
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQHPn2033150
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=VGMpmYFw4Uf
	nxcucMFcKMjnTRYxX2/t+/qg0TbI8UdM=; b=fvRqttqR9SEpYN1Zx331pwP2LN/
	7JC/fCYVRMRrOQ56G+cCjZFyq+qq5Eqf6RdLq9gRoEv+tRvUXHYO1yYyWgc6CTuZ
	bO9qfz09fSSPRDSoKuMhOlrSRLv6KsPYNX5oW77g96ynY9ujmjleZsCYvR9fuIBc
	A8Rzop+VFzwXvQ+w1mxafOucw3qakRyqmHQz8F0dnaLweJPeVX6IfmPjG34RtJ1u
	5y14jXkTkCdvcnA2PE2Ji1M1ACH0uixDqENxqNxUQlZuHst9VbTOICUFyTfakFmf
	6qRyjdj6DsNDE4YAbVBTInKImilj9FbBPJpR3E5iIM6/i5uzORQIJzKO4ZA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx0hhq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:23 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-92179251e32so100083796d6.1
        for <alsa-devel@alsa-project.org>;
 Mon, 30 Nov 2026 13:23:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073802; x=1796678602;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGMpmYFw4UfnxcucMFcKMjnTRYxX2/t+/qg0TbI8UdM=;
        b=jsiVHLQi6DoIs1Py3rqW9h5iNyeTvrm0MM/QlwTkziq6T3A5TTetOtJkRuRnHb9/1+
         FinWzDSViXlq9eNbO7uuZwriof9egqw8plDvov39Xbw0wikbISoJRVkytdhTRHfhzNAz
         0UoFcya1ePuNMMm1gc3Yk7PtrLyMnZ7yrnW0ALAfaDWwq8+bHR5zrZCn6+1WUWe9+suV
         ucgQ9cglPB8CFY81ugpx/Ne3mNwtXPjINUq2QVMQub9Kdb+13N3zBRpL8NfeTwnfn2uD
         ySqzDKBBhds0ViQUTEuosk7f3Odh9oMQ2LAzNVJlAx7BMHENhYFqiaIYWLP0dj39Dq58
         yMsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073802; x=1796678602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VGMpmYFw4UfnxcucMFcKMjnTRYxX2/t+/qg0TbI8UdM=;
        b=c+hbyICS90K+Ol6zOdzecP69ewwqshvZit9+wigCVEKX+mUkRzugcP8QaKS49iBRZS
         PUJWFDJz7jHNzfwj44mtk6oIOegq6Az0Xtj9P0Zk4O5Bn3ChneNLgH/TgSG2y9YYbNOf
         xjmxFKuqYvxxfS+zJZv8oJRanUiQZIKibgefT+s7wZUQ1iQgAe/5P9m4rn1rSsL9cBBz
         MyK4ftLgwreVXShXuH0f2FlCMwlJt+iDTzX6PE0l/FfYgx6H+dpl+XLm3k+EL04awM8W
         0bk2ioTYM4oW2ko3cJNQNkADogHiWPTvTmMordRJeEanS81bfYa0T/0hWxsttWzcnYyD
         7ozw==
X-Forwarded-Encrypted: i=1;
 AL+hErGmiJhaZw/l1zcSWP51I6QKhCzUaOqadm8/2QW15g/4OpoFDhld999Vs70HfzfNYzWHpfIf2HZ0RHuV@alsa-project.org
X-Gm-Message-State: APuU4Z8iWdaLOgWYSWJLuNuZe1Vsttv+RadXc4tTbB7gguWsOzpWZDRg
	D2QPztWDa0yMfZli9gXpF3Im7uz7Z7QZKyifKjvKJ5i33TbbzNjnX2h9/wOkKJtTb/6CCEh4TWC
	kKW7HDB2SKllwXv5Fm9PT5L/emlE0Ms1CIzXcvZjVZHPJfyTJbNjJVyThGGKdkOeWnQ==
X-Gm-Gg: AZFdTZch7F5Xoi23LbMC6lHrIgeQj8pcavHU5/yXhktG9y7o7wE+o8LyCSrSitlr3Ix
	t1hf0QTdEPC/5SirQtlBcwE31SZDec80sz+jcWMOnVhe+mj3pjhwyS8nkh9d94xk2MRMz/c5w0L
	/MVv46xXTgDrN/0eORab/nqB6DKpBwj59iLaB3rFUPqmxCHEZNKrcejWfZ8+vJpqOtz9bOXldai
	bJ8wRSdBwtYhMiiol9XPqWo54z2gSqfYuQnAE+VV5N98tQLDqVwclPiqZ1zY8Kp/yDAwsT3Nude
	EmahjzCg3Y4ClCYruUu/GDfltSPeqF+qsEfCEpeTtor1sXBd9qvpGVX9woqYuNEsWrzU5oTBjsG
	3NGnBLt8BUOTWDB5ct0/XWslfDxkR+cCHY+Z0XvlIChBB9vbieLvGcOKVftGnFuf9
X-Received: by 2002:a05:620a:40c2:b0:949:7069:3f9f with SMTP id
 af79cd13be357-949ba9b11c5mr6430663485a.41.1796073802022;
        Mon, 30 Nov 2026 13:23:22 -0800 (PST)
X-Received: by 2002:a05:620a:40c2:b0:949:7069:3f9f with SMTP id
 af79cd13be357-949ba9b11c5mr6430657885a.41.1796073801504;
        Mon, 30 Nov 2026 13:23:21 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:20 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ravi Hothi <quic_rhothi@quicinc.com>,
 Jaroslav Kysela <perex@perex.cz>,
        Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@linaro.org>
Subject: [PATCH v3 07/24] ASoC: codecs: wsa883x: add VI sense capture DAI
Date: Mon, 30 Nov 2026 21:22:41 +0000
Message-ID: <20261130212258.7376-8-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0de94b cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=KKAkSRfTAAAA:8 a=oWCxSNl6vTUgLWVSTv0A:9 a=pJ04lnu7RYOZP9TFuWaZ:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: lN3FJncGWeTwljJ91lpAZ9lrJxNO7TVx
X-Proofpoint-GUID: lN3FJncGWeTwljJ91lpAZ9lrJxNO7TVx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX8kRPPpRx5NXI
 aGrF1Vr7G/4NO/4UtE8rg5LK+Br56ErstyjaR/EoeWKWtru0A7pLJG0+CrGMTkOSvo5SAG6Cik9
 16MPrVM2LtcwnOpeHkeULB3YFmYAshQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX1pAYCxgqRGrq
 aLPX2a4GRc0IlK7erFdAF9bRg/aE5w2EUSV5zDvIGYbeR3Vb2vm65wRAy7I+TGucAMWwbcl923T
 QHbI6wCjXOb6qgcVWBFZvKCcFZbrE7b6Il4AdQe8qefOiwcM1pLkush8RYjO8bpd1rf4TK4bjoN
 wuaiAS0YJuZh0kCjGgXOKtgvRw5BPgrI0ih24t4vhkmsauUdDRDOGQVfi6ds49X8z+4zTQVpONl
 StYsq+h03chuykyjopM7o4Gn0Si0xlyS4SOGkRRm10sfZnRgiruTr1fvTf5Xdwz5Og90iQ1SIvC
 T+cXKSOkREgiUoQeHBO7/5Ffzm+Rbvf18mS96tB7tWnfvHygaYwnKZrre42y8KNevEmuODKHpi4
 lLIXPTB2hia+dYDldvCSx/JMFhvZ8oVUhDGzvzkEfql2ssZ0N2cLpD6uVMV9yfxl2czPQcA+QkD
 8S01lOE2/c9bOgPTgyg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: EGUYYX657GAUHKCVB2XHDBV4JBWTM4WU
X-Message-ID-Hash: EGUYYX657GAUHKCVB2XHDBV4JBWTM4WU
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:34:15 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/EGUYYX657GAUHKCVB2XHDBV4JBWTM4WU/>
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

