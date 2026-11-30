Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A50606A337
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:50:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=dUexxZlQ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mq+YuFdR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dSbxUSL4
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 428CA604DA;
	Wed,  2 Dec 2026 11:50:12 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 428CA604DA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208622;
	bh=Bjy8eHuEoTNWK+SMGF/T2W17Ffk9Z/g+DRoiKnWSugs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=dUexxZlQKGnh6IvfpsS3l1fMR1aCYnMG1ttT58qn+yN/5+hsh9F7qSCU1AI5IVjyV
	 EI/M61JdCZqiLhSvRVC6v4Q75i4qlCBvANol21RESB/7iTie7MaGH4cCuJs952AMbi
	 LrdlRhT8oo4P24bPQXt9j+vIl0E97yyAhV1EwXpI=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 296A0F89731; Wed,  2 Dec 2026 11:37:56 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 035F9F89AB7;
	Wed,  2 Dec 2026 11:37:56 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id E16A0F80542; Mon, 30 Nov 2026 22:23:55 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796073835;
	b=IHvEtW8Ws89FlgKUsru1jmMyrf0onOpNsXJEjGn6STYkBSd2cpSnzeD6eyy2l8smkK09
	 gwbpZMQfvqwNJ6bi1h695l4TatobPlENabq+yFYD/eMmg6mFstzabGO4WoNXDolOPio/K
	 rsHSY4GZ2dWEeaQoj31onujBNIuejWbjLehrF6Ueu4jn4TOvts0cAq94+dIBMX0Pz2rcG
	 18g6YRJftmYdkIPYBSOd4Pq8b6ZN3f9JVsSRy0AUqSTQi6jXIUuFQ6VzmjB+S6G0bL9Y1
	 3w0Tuqh6ECCzeE1PSkQ4RsPBux8XDZ+ZuHb2uqwfJBZ4ctdrncJuKQSwBhwjgc7a9SQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796073835;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=Bjy8eHuEoTNWK+SMGF/T2W17Ffk9Z/g+DRoiKnWSugs=;
	b=JYbUMhDRJMvXFw84ZsGAVDKIx/4xr7r9TziI8oFBjwgmZmUZ8w3anNX/c7H5bKUI2dza
	 if95/jyyIF2tr+AEsSFhvWK4HuSY6oCvfLgdDpLPjoI6pbLNlPTQyTQhdi4txz//KQ48D
	 F6RE4m4/3OwV/GF1TfLXshLpGtg2ZhfyL2mmST9ha5iienvSlbndLQIzc4V7k848zxRxA
	 DXUzKpcMDvfzPaeRdGPdlAyjxa1nI2bZJpit1qTjN5Uz73tKLqB3w7b7SgGjCmik2MnhJ
	 QsJ7EwLwe70O+gSX1Dzpih0Ajnk2dGD7nAi4xuBQykb67ca3J/1aTNTfFZr3fSnp95g==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=Mq+YuFdR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=dSbxUSL4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id EF9B9F800D2
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 22:23:53 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz EF9B9F800D2
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=Mq+YuFdR;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=dSbxUSL4
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQHQ62033150
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=95xF7iVDzzy
	Yqm/M9rREQZwCw5MTwzADi9HlLQP5JGM=; b=Mq+YuFdRcTJThzUpn83/8y1IwEd
	cG8tQFoDl9xxi2mbvngen9Hh6Ma2FNeyC8MYA+PRf20urzzaxX16YT2FMu2/NM+4
	JDWwwtPV64am2DgRLYdzAkXE22zWEPk7GDPKkz0P0QuIysfBDncwiC/jcSNb4/cl
	KlOIad898lOikdPy+2pElpKBUdW4tCxBrNmMwxX1Xet91fE9AQ4uh8VOECcerNXL
	vgAfjf2OJCEHH7735hawZ8yhGcfGHwc5mAHu8Vmp5Os9vavua0rcELSV1F4i6/cB
	lIQS7TMKnTsXV+cFb/BLvzDW6ocdMn7vkdqgqiVQDhT94HQjd+tFlxYYDjw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx0hna-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:51 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-93f5844e383so1587236885a.1
        for <alsa-devel@alsa-project.org>;
 Mon, 30 Nov 2026 13:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073831; x=1796678631;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=95xF7iVDzzyYqm/M9rREQZwCw5MTwzADi9HlLQP5JGM=;
        b=dSbxUSL4bsxnVEzI0nfB0r2w9T8UB2tBUITSHiQrnYXZ4gfKAIT3GOIFNjgtXOxuBt
         mUviq8Yy53oEkoRDM7FbHt3mOxcgCPdvR38ADdjcO2gzi86mQH2GRdlGjiHb7Xx3zCGn
         bQfDsjLTlpt3l2SSklCHLZaftrJQFyXYjJWN+090lTl/TnTNbwyYySEbFXDJQv6O8oGD
         9MkX+vANgXpZboFgtsN52KCtHz4R2ykOeQLwUqSflukE3amtfZN8UWtjxaI59/0kuaQq
         kHwEOERE6Wxff4LO04viQ4ewyqW/ZOJCWQTw48GEQLZ5TtrXeMySarn2oPnF08vWY8Dj
         v7qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073831; x=1796678631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=95xF7iVDzzyYqm/M9rREQZwCw5MTwzADi9HlLQP5JGM=;
        b=FQuzbeP/rfkDRVJMt0mcOIuCsmJGdlPbLfr+hHf9qzCZflyEO3GkACP2RyvboDjjzw
         ZlkFYkIdZFN6AK4zZerqOoTwFk6tauTq0wbtugjE+caksBnAfQmwZHT7A5nkrcbwx8kw
         SB0bVBdqkm2iDzIeJMN7SK+aIag7fLMd+9CVqZydI308wwmTbbkoPy2jjMZB8Jb5P19g
         mL9jOd7CgbX6HZwmhs85PXL92jtugXgTwquRpodQn5ivZrSaqZ6ybnTl2F9uBObBLd+u
         WFdvmpt6I42VdMS6gqBnpaacuqQ2NU8z+4M3Mz8YCV64RTbUqAccqiOEHUcywxOGj/Dm
         Svqw==
X-Forwarded-Encrypted: i=1;
 AL+hErEaYC3h2Z4s+HKNKJr6rzRGgrkYk/+nh61iAP8YRB10y6RUS/TxPthK00kXXc+sLFOA1HRP5MhTVN8k@alsa-project.org
X-Gm-Message-State: APuU4Z/HuQyURr85Abi0GxQB7YfWNyh0mSUtjflgr/xUpnHFnFHR1Ilg
	BdT+QWZ9qKwHizFP4jkBBwHbKuR7tFaxZrIPGQI1yTHOK7yXOeukPWMh6a9LUrichbfMLSOYuZa
	6odJg6jrbf0wUAuXKnrHQoq51kKdgMO6j5v/nLZdtVfcbrGicMr3RGEr1GK0d+QZDuQ==
X-Gm-Gg: AZFdTZfc8FrymyMqF+EnQ2HoqXUPMI4YzjaqQ235xfrOkFpaKTMOftJvpXRH6SZBzw7
	8JW8CK0E4XuP4lMuCMXAxZ3fLlkbXA9SKKQqPAldF592EsMOVJ4WMusSXXfPpHYP9I4aJfqR3Xt
	EIl2myz0hHrVTOyZUXBnG3HIrtYfKMucr6N6fece6XjVXkGYmM1P3paPQ9711TPb4+cBkSlNQTB
	0f2isZczEBCm6lHlHE+4opODYyD6GCDtpc65iLcQBelTGow1/Ve7EhmKGiDvNM3L+OfMqy0QFcy
	YXWaPkx4hq460GxXLw7Jw6H4hYf2mb7UY9FdWggdyKti7a7LqBOzxGWHGBflMavL0Zf2fWe0WDb
	E6gefGHR9GxU9fOAtk1/gfUgHceZzl0z6lOT0qXw69dUsQkOvVOLOzQazo28iBCtD
X-Received: by 2002:a05:620a:4608:b0:949:710e:2cdb with SMTP id
 af79cd13be357-949bab27025mr6581542585a.69.1796073831032;
        Mon, 30 Nov 2026 13:23:51 -0800 (PST)
X-Received: by 2002:a05:620a:4608:b0:949:710e:2cdb with SMTP id
 af79cd13be357-949bab27025mr6581538885a.69.1796073830631;
        Mon, 30 Nov 2026 13:23:50 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:49 -0800 (PST)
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v3 23/24] arm64: dts: qcom: mahua-t14s: add WSA speaker
 protection VI feedback
Date: Mon, 30 Nov 2026 21:22:57 +0000
Message-ID: <20261130212258.7376-24-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0de967 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=PlqI54VOmiubEWYg86QA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: syu3ThWmFrQpencM3LZpSHS544dA6uue
X-Proofpoint-GUID: syu3ThWmFrQpencM3LZpSHS544dA6uue
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXzteAUsTZACBZ
 urKVztpWYpmKvnMyjDROMiA6yfAcCwAugVt4PIuPJYAq3WMO1I9FKFcBz6WeNluTf8SPpt5rUJm
 4jZu7dPtV2IoYlvmIWBEmznqzDrYyzM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX5hiwdxvYx9PO
 Cazlr1lLL35dR6w3hDh196k016HZuDsldyCEnPNlV8u7GGkamZ4G7bIHacLqygXzxRpFxO1ogJX
 EDAYXaO9Fu/opgLxrEjMbHqZVE8truxnHQBL/8FGjDTkPG2InYxXCNp7pjzKVvzZhdIQdTYZDvd
 aK7LgXENwHeQH5ZGth7LvqdZzCqAeq9Py3zwhLsGP6uW6B+Mg3JJPCI1LXiv0W/6+ap/Y0rE5oQ
 ywOzBwACmDnn12AH5rHowFXwk+gd96T1yJlrcvlrMXOzt5nL15s6Suz/04fN/ilnVmJnJudpNEa
 5mYvYwCWeu0iYrahew0blqVr1vSMKyu3O+/QXJ+kUJRffcQLllXoLf0M0yrTR7Aol02tEtxJYOl
 HuHhvKdSlpVqy6blSU+naZXkR/mGvJx0DVb6Y3kySuHpNi0yFtWzs3K22DWe/xn4VBHoZawUNPb
 nVMt9STcT3/zLLKHceQ==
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
Message-ID-Hash: CQS53QTNBCGPTMPWPMUN6KSVKCRQXLKI
X-Message-ID-Hash: CQS53QTNBCGPTMPWPMUN6KSVKCRQXLKI
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:35:00 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/CQS53QTNBCGPTMPWPMUN6KSVKCRQXLKI/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Add the V/I sense DAIs of the two WSA8845 speakers, the SoundWire VI
ports and the WSA macro VI capture DAI to the WSA Playback link, for
speaker protection. The speakers now expose two DAIs, so give them a
'#sound-dai-cells' of 1 and address the playback DAI explicitly.

The playback-side WSA SPKR codec DAIs sit next to the speaker-
protection VI capture-side DAIs on the same WSA Playback link. One
MM1 playback open brings up both chains via the machine driver's
multi_direction_codecs flag; the SP<->SP_VI control link in the
topology handles the DSP-side pairing.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 .../dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts  | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
index 34ec5a52aa02..627c665eef43 100644
--- a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
@@ -267,8 +267,11 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&left_spkr>, <&right_spkr>,
-					    <&swr0 0>, <&lpass_wsamacro 0>;
+				sound-dai = <&left_spkr 0>, <&right_spkr 0>,
+					    <&swr0 0>, <&lpass_wsamacro 0>,
+					    <&left_spkr 1>, <&right_spkr 1>,
+					    <&swr0 12>, <&swr0 13>,
+					    <&lpass_wsamacro 2>;
 			};
 
 			platform {
@@ -775,7 +778,7 @@ left_spkr: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrLeft";
 		vdd-1p8-supply = <&vreg_l15b0>;
 		vdd-io-supply = <&vreg_l18b0>;
@@ -787,7 +790,7 @@ right_spkr: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrRight";
 		vdd-1p8-supply = <&vreg_l15b0>;
 		vdd-io-supply = <&vreg_l18b0>;
-- 
2.53.0

