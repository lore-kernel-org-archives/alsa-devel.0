Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55504606A334
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=RD+9k4VX;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QGSphNYV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QktmZCni
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id C05236048F;
	Wed,  2 Dec 2026 11:47:11 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz C05236048F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208441;
	bh=uEwmlJqwc5cH6Xpw2kHAhHCx78Elb35jf5hZRvvMoh0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=RD+9k4VXucaB5Lo9CmVky3OuOSKDWnrXPgU+Sgyfy+bqjzsIc6tFr5P5MJXVGK8rV
	 FQOndiemQV+7Ji05rKl9cbuoIFe/Zw/ZV5KSt4xDLzbkfGdIasRSKvu60t9cifup+w
	 khC64ZJwtfTNvAv4JjhYeqoNIJKJJINyi6XNNNlQ=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D638DF899C2; Wed,  2 Dec 2026 11:37:08 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 9750AF899C9;
	Wed,  2 Dec 2026 11:37:08 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 3355FF8026A; Mon, 30 Nov 2026 22:23:39 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796073817;
	b=niMpPZsq7NYXG4uiLKQNglG7QMAX9UxyVajIG/WKsIeetBo7jNmUcLVrcmY0o+snADnS
	 jE0RWUfFBgk8n1tOC+yWNodoDGDk0tga4wW+nuZDaOnBTnSdk09Iwi6lLE9NZS3NmybUV
	 xxz/O3+lCRZm5kl2tn91k5f63rNWkM6HmMNjn9g1XpIfVrp25isd6FALJVXx6STi9gzxO
	 S3LLLJwexNeYD5n2nNYBzzUqSZxeDIT0a0Ay4X/0TMhHWas/O33sebK6l9V8LxLm7ppxj
	 KJuMkLMxETxT65Qa9ZIhGvwGa6knZF4rt7V8sUgCMAkjIaukOLRcQDUV3tUo45/evDg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796073817;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=uEwmlJqwc5cH6Xpw2kHAhHCx78Elb35jf5hZRvvMoh0=;
	b=bwZXsU3n9OqCW+CBwKOekgKGOsZRCeGU8RUxrTwfilmx5e43MOniTaG8GaJnApFc0S2e
	 7akFN+FoGFHCkbOMshhr36ec5oWgbnjMk3Hn6BxW/j7qedmcSss9jZqo5Jd621J9BLIro
	 atThjan5vN8VUVdiJV0HoOOA3XsEBCnyX0eUS8ZVWczTkB0yUKrSIlvXhiX1fFeX+wtqX
	 SvT3wfku5ilUErcSJ8Go0mk/20ELKuZgJ0CEhrdi43s8lfRfUyNA6Wz7HMkIfdMjfIjxU
	 z5wcyxP9jeLVTHrBYjVMg0ysw8R2Jr6uPIoRy0AQEjzok4JySH3RK/BNOcq+z5BVdPg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=QGSphNYV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=QktmZCni;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 5FF07F8021D
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 22:23:36 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 5FF07F8021D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=QGSphNYV;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=QktmZCni
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQM103186512
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Bo02fidDDIi
	7RXVEkPJ4luywF9zI8GuniBVZtXjrWeI=; b=QGSphNYVyXA9/Lm3QpD1jyqZnLj
	u2oD7fXOY2Ntl6xTJorowbi2ud5/cy5lTtk/iAMHHPnf8IKdOTdF7mu8UDMNLvvB
	v5UXDInOLVtaT0OjwkZ18RMcOpRE7uiVUYXp+ysnEnrqdpzufZpld54Lam8hqU6x
	fn9FJ27P8GKZ9ihGJHgQg9jNG2bh8cr3tBoj6Qay2I9uT7K0BbR5/ajgSPb2RKBz
	xB2ucINAgXn810Nupmcw3zqyfDfI2A/lHexSKs2QicAWQtBti+QLk2x1RDRXs0Zy
	3eADqX/8JvQobZ9CwfjABE7sNJhcb1bhdQHMgazQi8VXxaZsgUPaCbT5a1A==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfu9vk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:34 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93cb7f9bb86so2063779985a.2
        for <alsa-devel@alsa-project.org>;
 Mon, 30 Nov 2026 13:23:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073813; x=1796678613;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bo02fidDDIi7RXVEkPJ4luywF9zI8GuniBVZtXjrWeI=;
        b=QktmZCni14xqpWU9jtBXLAPlKnJS18KZutoD0Xwtv7pqTExMWD4JibEpZfh7lHk40h
         QHf2ZvqVkC9abJDorVw895erX0d4mi8Y+RnQbwKwxrxWrLqyl7kGvYZBHiZ5fbDSGM5B
         Pc5ZPH7M6E/RJhC1MNRlusv70HZ5dibquylMYTAxoiZtu6FjFKMLY+LBeRdNFTGF6cM8
         BqiqDfrjhN0c+TEOs2Ppnkin8MPqrQ1DNTMueTaCf4RLP7pGIOI0j7br/bkeMyxNv7q7
         mYwySo+aj96RDzN+d19JbIu9F5RxKVMGWFCvzAiso+5OHAwSHEwYPnJ283gHd1wVrnJT
         JDvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073813; x=1796678613;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bo02fidDDIi7RXVEkPJ4luywF9zI8GuniBVZtXjrWeI=;
        b=Ts3pV10teeWHfY4lu6RmgddiC55vIr/JXV0W/F9I5+OmUP0M+t6pVt9J+hdkgH4naP
         GBgjOZBYCNiqdWE6FL9DC5vLRjLXaUOqBtB+k/2BNFpbV1yAgF4Gb9T6/xxPG0g9RLdk
         N3+maRExz4aGdyrpTg5sL8LUinH1n+CHqAgy9NJegGROEkJJC5alSf7mgHvcMzSz+anD
         Vu3Z7kfruPibKh1sLWknxP2BbHI9uuXAiX0x1iA8puAyvVu2fm/cRMgH2bT6AUEGhF2M
         HCTa3lnY4GaK0J+CTGzNnSYn9v0VQwkNxshRrFjNpLvLyPmLPkKSK3Rd1hPRVYGJhcEl
         XCfw==
X-Forwarded-Encrypted: i=1;
 AL+hErFxKL7ShZsKga9iafu54FfP+QtlntTP2H5la7Uj2ZMBqDP3PbO5yCpievE5P0NJSME6oSMw9249PODK@alsa-project.org
X-Gm-Message-State: APuU4Z9hlDzHH83V6ZxiF7N2VEU2oDmR9xTdBzBQbx68Kv0MOy9bdC40
	e7lQCSYcIesTYyDCzFwgUezmgVaM2cgzhdWE9r6aYGuyNroC/et4s/c7MBrENJnnrEPibNCHl+H
	0YUqeteDg3cDml+L0zuDwxk19H4up4BA761u+TfeRutlqrtPcHudGnH88iu4O2l7xwA==
X-Gm-Gg: AZFdTZcScoEnMZxfoUtCbxSe6mtM8tR7+rSaMzW9+vKbJiLW3P5Rc9Qa43hh03AM1G2
	Rinw/JOBj1DvyXOJvcB5eQKIvvk0GbXtIK5Iezll4rGmNtr+yOPzw1Cyo+rgwPJeZ54Eo8/g5Zz
	L5w6cfmCvkPwuIWsNC3PcQt22+KgZvcckm2IWlBDIVOUHrwfGj9YAbJKtGPVZViySxU97LlPSHJ
	Vqonxh8ywx3Z4wBurneLKCmZ5NeodB7YwFfvh2FDywiqIC679Q+kdgyooGrVGrcoGtmYzsbjfIy
	znOY8b0AcRr6mVouYh4hBPhtOfBzkKsgvMMZbqVmjdcjNzQI+zwknHWsEwZqgG+D0c9pzwfiC31
	0UGsrth48mwxZk3wvkpxRlhzCtxwLttJDqg2sGOaFvhdaeQVWulek0BACaSWWQEN1
X-Received: by 2002:a05:620a:46a5:b0:949:3f0b:4cd5 with SMTP id
 af79cd13be357-949bab1631fmr6221325585a.71.1796073813191;
        Mon, 30 Nov 2026 13:23:33 -0800 (PST)
X-Received: by 2002:a05:620a:46a5:b0:949:3f0b:4cd5 with SMTP id
 af79cd13be357-949bab1631fmr6221318785a.71.1796073812652;
        Mon, 30 Nov 2026 13:23:32 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:31 -0800 (PST)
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
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Subject: [PATCH v3 13/24] ASoC: qcom: audioreach: add speaker protection
 calibration trigger infrastructure
Date: Mon, 30 Nov 2026 21:22:47 +0000
Message-ID: <20261130212258.7376-14-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX1y9nVVa8jCTA
 TseMurEMoMXuuDfj+z0Kx7zrDGzWxhvwIQGxshUaNPjiv+t+KIvAt2ovxkvNeUSwqp5jffDPiwq
 pJ9qnezCr+OULykb5L8Ro6BnOlST2pY=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0de956 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=5LjmXOTvIIUa77iOKnEA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: kOx0FERST32ac5176RJ8eeK1X1cxRUF_
X-Proofpoint-GUID: kOx0FERST32ac5176RJ8eeK1X1cxRUF_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX3HZkRs5SHJYB
 BZ0rI8VILTpAcKEk+Y1bvCVWp8fbuLxYWLj32MXnY99BtfJ1PBMJPWGuy+pfkuC1M7iHAKTOvf2
 9nDy3yyyQUz4sT/a5EnhYGXXAWHu+0xbNu+gZedq3PrH0WRNCHDIEaa1wNuA2Yh7RZbO+rrva/S
 gjseGOznKcodcVuqzZyT/i3IINMDMri3+zXdSgBKMMEpd/4QjhckAOndyCZQ/gZdJX1XfcvMDrt
 kuMQfwmw3Fq3jdvKrAU1G5WESYfNzQ1W3CRAS0v/nA69TovJ3HkZ4o5u8t6EVmGiLY2+ekxewSH
 ExSuKEfxI774oTE0AkxG8Xa2ZVsazPNlEaf2E8uLqiSs1vDvLaCH+xTyamYIOpEf72TWNbtB47u
 czEceSIyv/Zk6SClgSjJ+9Hg0M5jPBmhHi/LIleBPNhl48AEzVcu3Q9sbmZoItk15k/mO/K9Q6D
 pxAYp9z4cxNpepEd8oA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: SFLFRG5KHUODDIPGUZGBYMPL7KTSH7DN
X-Message-ID-Hash: SFLFRG5KHUODDIPGUZGBYMPL7KTSH7DN
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:34:22 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/SFLFRG5KHUODDIPGUZGBYMPL7KTSH7DN/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

Introduce the speaker protection operation mode as an internal state
(default Normal) and a write-only edge trigger to start a calibration
run:

 - sp_operation_mode holds the current mode; audioreach_get_sp_operation_mode()
   exposes it as read-only status for userspace kcontrols.
 - audioreach_trigger_sp_calibration() flips Normal -> Calibration via
   cmpxchg, returning -EBUSY if a run is already in flight, and arms a
   60 s watchdog to bound the armed state.
 - On the DSP reporting terminal state for every speaker, the mode
   auto-returns to Normal and the watchdog is cancelled. The VI module
   path uses the current mode on the next configure.

The calibration run is edge-triggered rather than a user-visible mode
so a stale alsactl state file cannot flip the DSP into Calibration and
nothing can leave the system stuck there.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 69 ++++++++++++++++++++++++++-----
 sound/soc/qcom/qdsp6/audioreach.h |  2 +
 2 files changed, 61 insertions(+), 10 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 2b5c083b8ae5..130298a28749 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -5,6 +5,7 @@
 #include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/apr.h>
+#include <linux/workqueue.h>
 #include <sound/soc.h>
 #include <sound/soc-dai.h>
 #include <sound/pcm.h>
@@ -13,6 +14,8 @@
 #include "q6apm.h"
 #include "audioreach.h"
 
+static u32 sp_operation_mode;
+
 enum sp_vi_cali_state {
 	SP_VI_CALI_IDLE,	/* Not calibrating */
 	SP_VI_CALI_RUNNING,	/* Events arriving, none decisive yet */
@@ -1482,6 +1485,48 @@ static int audioreach_gain_set(struct q6apm_graph *graph,
 	return q6apm_send_cmd_sync(graph->apm, pkt, 0);
 }
 
+u32 audioreach_get_sp_operation_mode(void)
+{
+	return READ_ONCE(sp_operation_mode);
+}
+
+/*
+ * Calibration is edge-triggered rather than a user-visible mode.  Guard
+ * against a trigger write while a run is still in flight, and bound the
+ * armed state with a watchdog so a trigger without a matching playback
+ * does not leave the system in Calibration forever.
+ */
+#define SP_CAL_WATCHDOG_SECS	60
+
+static void audioreach_sp_cal_watchdog_fn(struct work_struct *work);
+static DECLARE_DELAYED_WORK(sp_cal_watchdog, audioreach_sp_cal_watchdog_fn);
+
+static void audioreach_sp_cal_watchdog_fn(struct work_struct *work)
+{
+	if (cmpxchg(&sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_CALIBRATION,
+		    PARAM_ID_SP_VI_OP_MODE_NORMAL) ==
+	    PARAM_ID_SP_VI_OP_MODE_CALIBRATION)
+		pr_info("audioreach: SP calibration watchdog fired, back to Normal\n");
+}
+
+static void audioreach_sp_finish_calibration(void)
+{
+	WRITE_ONCE(sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_NORMAL);
+	cancel_delayed_work(&sp_cal_watchdog);
+}
+
+int audioreach_trigger_sp_calibration(void)
+{
+	if (cmpxchg(&sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_NORMAL,
+		    PARAM_ID_SP_VI_OP_MODE_CALIBRATION) !=
+	    PARAM_ID_SP_VI_OP_MODE_NORMAL)
+		return -EBUSY;
+
+	schedule_delayed_work(&sp_cal_watchdog,
+			      SP_CAL_WATCHDOG_SECS * HZ);
+	return 0;
+}
+
 static bool sp_vi_cali_state_is_failure(u32 state)
 {
 	return state == VI_CALIBRATION_STATE_FAILED ||
@@ -1588,14 +1633,16 @@ void audioreach_vi_calibration_event(struct device *dev,
 	}
 
 	dev_info(dev, "VI calibration complete: %s\n", success ? "success" : "failed");
+
+	/* Edge-triggered: the mode auto-returns to Normal on terminal state. */
+	audioreach_sp_finish_calibration();
 }
 
 static int audioreach_speaker_protection(struct q6apm_graph *graph,
-					 const struct audioreach_module *module,
-					 uint32_t operation_mode)
+					 const struct audioreach_module *module)
 {
 	return audioreach_send_u32_param(graph, module, PARAM_ID_SP_OP_MODE,
-					 operation_mode);
+					 READ_ONCE(sp_operation_mode));
 }
 
 static int audioreach_register_events(struct q6apm_graph *graph,
@@ -1639,6 +1686,7 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 					    const struct audioreach_module *module,
 					    const struct audioreach_module_config *mcfg)
 {
+	u32 mode = READ_ONCE(sp_operation_mode);
 	u32 num_channels = mcfg->num_channels;
 	struct apm_module_sp_vi_op_mode_cfg *op_cfg;
 	struct apm_module_sp_vi_channel_map_cfg *cm_cfg;
@@ -1662,11 +1710,13 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 		return -EINVAL;
 	}
 
-	audioreach_arm_vi_calibration();
+	if (mode == PARAM_ID_SP_VI_OP_MODE_CALIBRATION) {
+		audioreach_arm_vi_calibration();
 
-	rc = audioreach_register_events(graph, module);
-	if (rc)
-		return rc;
+		rc = audioreach_register_events(graph, module);
+		if (rc)
+			return rc;
+	}
 
 	op_sz = APM_SP_VI_OP_MODE_CFG_PSIZE(num_speakers);
 	/* Channel mapping for Isense and Vsense, thus twice number of speakers. */
@@ -1690,7 +1740,7 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 
 	/* The DSP calls this field num_speakers for the VI module */
 	op_cfg->cfg.num_channels = num_speakers;
-	op_cfg->cfg.operation_mode = PARAM_ID_SP_VI_OP_MODE_CALIBRATION;
+	op_cfg->cfg.operation_mode = mode;
 	p += op_sz;
 
 	cm_cfg = p;
@@ -1781,8 +1831,7 @@ int audioreach_set_media_format(struct q6apm_graph *graph,
 		rc = audioreach_gapless_set_media_format(graph, module, cfg);
 		break;
 	case MODULE_ID_SPEAKER_PROTECTION:
-		rc = audioreach_speaker_protection(graph, module,
-						   PARAM_ID_SP_OP_MODE_CALIBRATION);
+		rc = audioreach_speaker_protection(graph, module);
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
 
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 9d9449062b83..baafd3bcd0c3 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -1114,6 +1114,8 @@ int audioreach_gain_set_vol_ctrl(struct q6apm *apm,
 int audioreach_send_u32_param(struct q6apm_graph *graph,
 			      const struct audioreach_module *module,
 			      uint32_t param_id, uint32_t param_val);
+u32 audioreach_get_sp_operation_mode(void);
+int audioreach_trigger_sp_calibration(void);
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch);
-- 
2.53.0

