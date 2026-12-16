Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5BC606A320
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:11:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=e6fds96V;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sce9ULv/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dvz6sGgX
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id D5BE06024F;
	Wed, 16 Dec 2026 18:11:37 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz D5BE06024F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797441107;
	bh=bJ84wgcUJRaJJpLPoEhX7mCcylBDtlirjApZR2j4xAU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=e6fds96VZ7W9L1Uaia0RnCRTG55anEuqaGXipLou2+FE9llR714kjEpnVLlFJtJw6
	 aARdwrWkQUAEOm+AUuA4UGQMr3FRDl08SlZ1reemQmfr1mDRIgsDpWHljbw09gkXoj
	 RAzvs4Zvo0U6T976UqFPcYHc+YhUskr1EXplB3RU=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2DE40F89921; Wed, 16 Dec 2026 18:04:07 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id DF34BF89890;
	Wed, 16 Dec 2026 18:04:06 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 36A7EF8055C; Wed, 16 Dec 2026 09:04:16 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797408255;
	b=B0veyh6FphXmB6pFdMm2OFthSfM4932dmOZlj+JIEs8CBpvuW0P+Hw0kEilaNm94Xk87
	 MC/99uj47VAIzkSbgiftoV86gtGO0KFv0gw2G7yAyPzDVa5FRMgwPEHVIqof53kECtBbn
	 bGtP8/pqzmy20/Q0Bj9ueNKT52NuudZmNVA/jifsI1KgBPAZ7w5QCSDmxHXj+8vSranMi
	 dMwfKIMjHGH5Loujb0oLBZDE/qlp1hSZiGDlh3bQLaWIxxL6uNgrB2yIBWNiDrBz+BJZr
	 o3BzkKlWqaAyEJKrriHIH5kUvp1qykkEdDDyaVkSlOrPSkm9/9F+VeZlDXLLQF1avug==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797408255;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=bJ84wgcUJRaJJpLPoEhX7mCcylBDtlirjApZR2j4xAU=;
	b=OVfy4Nl/EgyXWnmdTU0GvgAhKf3oVyIXP/IgCPt3AO/+rEznSHrqRKZAQeA3VFAZ0ZhO
	 kdHuyPp7S2MIlUVe7Pa0qGJCq5JXHpitLkw/QqccBn/1ajG7EKhwxg5z8BF60EqtIDHPI
	 AfpNCqGyklwjoWHwfz0X4fwVF/W4ueAROi3QDo/stI/4wSZa6EIzUfzeEyt8VqXCGEJ0n
	 gx+Lv54uOa7U5aS6rEhfWCL96kW5V2fQcEsfTTieyehJ5g61DX9Y5BKcnfZv/EumBjJor
	 hhzkcixUybKtkYi5vE3z1HkPZq9hUl+WuxHuo5dcDASSQ/qq1lGGXQKb4ci7oQ5rtPg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b="Sce9ULv/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=dvz6sGgX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 2CD4BF8012B
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 09:04:13 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 2CD4BF8012B
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=Sce9ULv/;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=dvz6sGgX
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG23wNu732610
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:04:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=bRkTMard21b
	7b4oTakBYy2OS/YBSOeHvihe4l4dyqUE=; b=Sce9ULv/vOS1Ot5tZx+G+RI4Q9C
	pjpDf6xsWHVnv6xkGdnRbvbGnMEx1fbygDFeaKZsMpNq2mb5sRsDj38us86Q69HB
	vG5Eq5r2aQkHdQ0VcbLhuS2paU1gblCxKZRQl5FCcoZrO2plClYx4yFzCauCzq1V
	cYKjRcJdc54LeZN0+5DYlLm4ZA3wNHWQd613ifG2O7bESueMOUeA9yPJaGo3DyCA
	imD2GGSddKT5+yWzmt5r7iPhOUdbkBui9rLcis1HiGBbN2nHHQ96tnuy6G2IBdDk
	3/MpM/j9vVOOqAl96xY4ib6y7Jdw5Ec/BPTerNdb/CDFsHb3AOOttNTH5Ig==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com
 [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjh9ct-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:04:11 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id
 ada2fe7eead31-7cc48fbca26so235254137.3
        for <alsa-devel@alsa-project.org>;
 Wed, 16 Dec 2026 00:04:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408251; x=1798013051;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bRkTMard21b7b4oTakBYy2OS/YBSOeHvihe4l4dyqUE=;
        b=dvz6sGgXcmrikdbH8QsjaZ+0kDstODX0IJXGGlW9BfFKL9sxHuXVbS+d1/QgAeVXX1
         PmQiZQjtN/xhgJqonUM3EjoiYfCTzdpHLH8LGs4DxjPfXtEgzL/w7f13Af07w0WYIWBm
         HI2LbEfIGAtpiNXI3CKnbmg9SaqWNHKK0ZZq6sWkCG/TFy/vbiAxdxS12GfP9LnfAtnI
         MoTtzMemfcaHNkjLZ2+zEBnbmW4iemw4Kv+n2Asbh2KmEaxp0tj7Ms11x1aPwVtaUCg8
         DsRY2/MYtSzynG1ztrzWYBV+B7Zd9fisaM74gv2HALpz4F4tTT40eFmVgetgou5HKZno
         ZoAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408251; x=1798013051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bRkTMard21b7b4oTakBYy2OS/YBSOeHvihe4l4dyqUE=;
        b=j6NXOo+zCFAESdwbULl4cR6UR6JDN68XuTJw2mikxlxSz5OKxuLRyOMveqUlomuuUb
         RSt+oce7nw5wLg2AQoBgmVdm+QImc3TZXAKtjS3N/NIMoH+VK7wMe7bozksK5VDDF5Uz
         zL5oPB2/ZgQANf51ns6mwmPwyiTBJyeTHud4O8YPxpajXoBvpqDKeBxnEMgyae27hXhV
         f4NB3FE2qJBrR41PNC0FZeUwAlJAcbrjKnm6hl8+JtDhW6HXGdmDm2rJYXJduJjBkn0Y
         pHegcbMk24wSqOkGB/+lbrDaoEo7YPKG93aicuL6DpJwbzpoLNhdH/xaYJy1MQJrUD8n
         EV8A==
X-Forwarded-Encrypted: i=1;
 AL+hErGMYUEiCu5mN9chfkjo0pSSHvASZAq11APHc+JYqu0rBYXeknuDCPdlMkU3/MYBuxEGvM9SnE28xo71@alsa-project.org
X-Gm-Message-State: AB4q+uH84CJT76+8U0D9jK+wC7Ucn/JcZ0G/l/jJ50wkh38fhvCAWkCq
	//oqIs66hjeE7qL1haOyy1GRy9RCls89wUpf6cAx5USNbrzJxbaRiITLxU7dG5wZpw99c3Hv5oh
	fekULaB1HHQcaE5wpEac+eNZudIETUdwLlMbccf2wPH5N8IOnJXNKLoaEXV5zfwymDw==
X-Gm-Gg: AZFdTZdzivfMAeQMcDDrQdwh7EdZ0ze5AdQrj6mxK3EcFS2Cxs1h20Fk2leRz3hXFVM
	l8fbu//EYX7ChG+64alvsIwCerqd31eQYV8tU6muhObgc2Dynuo7EPuSPFGca8Y447gINcWl7YZ
	KNALLZ1DgpnX9kd2gkBOzhyy2yIxI1xPHTo1p91lZzEAy087Ab3MYYBpmDx2Jxlpq84eEWydrA4
	r+IaSQWmY8LSZ1NkU1NO/0+mWjbrnIqDVyy6wcwHiWORIeLcIzHMzswik09zzQrdLSiZZZeM+iC
	HjIBFvBcJHpYaU6IJx4RjanJbfMgAah+wywPIoccwLBhe6bhjmSiWBYKuJhuUNDzABMe3n8Eowi
	KD/8WLwWwRm3lBigw3JeMlydeIY/jN47q7YLDizS25/tIv+w2ZaVPMarNvp3X/GtunigmU+aPdS
	4=
X-Received: by 2002:a05:6102:2c0f:b0:7db:75dc:714c with SMTP id
 ada2fe7eead31-7dbd25a3607mr426484137.23.1797408250940;
        Wed, 16 Dec 2026 00:04:10 -0800 (PST)
X-Received: by 2002:a05:6102:2c0f:b0:7db:75dc:714c with SMTP id
 ada2fe7eead31-7dbd25a3607mr426466137.23.1797408250502;
        Wed, 16 Dec 2026 00:04:10 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:09 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 18/25] ASoC: qcom: audioreach: pin SPEAKER_PROTECTION_VI
 media format
Date: Wed, 16 Dec 2026 08:03:16 +0000
Message-ID: <20261216080323.19893-19-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: iHWx9-tT1w73rXuCCEcU3ssA4OE3lPKA
X-Proofpoint-ORIG-GUID: iHWx9-tT1w73rXuCCEcU3ssA4OE3lPKA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX4Y/+OBXq52WH
 Ke6u6CQas/711YIv3om2yOhseu1OjieDD1BxXLxoD5vVpqcAHrh4mnXBbxHbYIMHxqX4D3k3AfJ
 GKaTUQJ1H2ZKVm4e8/CsnJzBr3ZiJ/s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX5GIdbnPlKdl6
 RL3+b7/6REgcIP5KoaeLhOYFzV6RsTNgZs3uPfX9oqOIZTGlOmQVQ3cAlgPXxzVh+Sngh9DDtrS
 LEKbdColdC6BPS+kGTk3FCcEIR004aGMjKve7mL0SQp8Y3vLEF2bxyTQHsym1DQBmJdmPR9Fftz
 V3Wmu4ed+OeXRS3e9UO6/tYz/nsiGfV60Opn9oJgO4DJTLOuKNW5gPDAQhiHRdB/HHmNXyB1aLk
 wPpJResoJrfy9wdUhpiPFWYMPO/+G+9ypLH8PGU7cQ23bxDQzSjJP5HTeeo0ljDig98+BGeVRV/
 N6eCApBXC26KEFXHSj26aa+W1YGkraZxUtYYuOGKMEvK2kDgxeC4xS9gb9Pu3/IK+zMAlQEUZe9
 kCEthSjqTVtonR0Tqd/Wt5KZIlwqURzNnDUlJ+/iPQh6NlQGJ1yMq8Tle8UN02EGleowHPUROVj
 bRX6zk1hYOaRpjD8nzw==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b2245fc cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=2Irll14qWxTS2nb0BqIA:9 a=-aSRE8QhW-JAV6biHavz:22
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
Message-ID-Hash: 4UYV7CFUTBBVSE7SKMAOORS4JQJ7KBJN
X-Message-ID-Hash: 4UYV7CFUTBBVSE7SKMAOORS4JQJ7KBJN
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:02:57 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/4UYV7CFUTBBVSE7SKMAOORS4JQJ7KBJN/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

With multi_direction_codecs the speaker protection VI subgraph is
opened with the playback stream's parameters, but the VI module and its
codec DMA source always run at 8 kHz and 32 bits.

Use those for the VI module and the codec DMA source in its subgraph,
and keep the channel count, which follows the number of speakers.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 19cbb6098fe3..ce6e807079af 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2162,12 +2162,41 @@ static int audioreach_speaker_protection_vi_static_cfg(struct q6apm_graph *graph
 	return audioreach_speaker_protection_send_static_cfg(graph, module, "VI");
 }
 
+static bool audioreach_sg_contains_sp_vi(const struct audioreach_sub_graph *sg)
+{
+	const struct audioreach_container *c;
+	const struct audioreach_module *m;
+
+	if (!sg)
+		return false;
+
+	list_for_each_entry(c, &sg->container_list, node)
+		list_for_each_entry(m, &c->modules_list, node)
+			if (m->module_id == MODULE_ID_SPEAKER_PROTECTION_VI)
+				return true;
+
+	return false;
+}
+
 int audioreach_set_media_format(struct q6apm_graph *graph,
 				const struct audioreach_module *module,
 				const struct audioreach_module_config *cfg)
 {
+	struct audioreach_module_config sp_vi_cfg;
 	int rc;
 
+	/* The VI module and its codec DMA source always run at 8 kHz, S32_LE */
+	if (module->module_id == MODULE_ID_SPEAKER_PROTECTION_VI ||
+	    (module->module_id == MODULE_ID_CODEC_DMA_SOURCE &&
+	     audioreach_sg_contains_sp_vi(module->container ?
+					  module->container->sub_graph : NULL))) {
+		sp_vi_cfg = *cfg;
+		sp_vi_cfg.sample_rate = 8000;
+		sp_vi_cfg.bit_width = 32;
+		sp_vi_cfg.bits_per_sample = 32;
+		cfg = &sp_vi_cfg;
+	}
+
 	switch (module->module_id) {
 	case MODULE_ID_DATA_LOGGING:
 		rc = audioreach_module_enable(graph, module, true);
-- 
2.53.0

