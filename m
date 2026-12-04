Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97FFC606A688
	for <alsa-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=GausBS9m;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B7keVwQe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lh+g5D4a
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 5BC9460381;
	Fri,  4 Dec 2026 20:43:12 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 5BC9460381
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796413402;
	bh=zLxIbEe9jjPd8rToJX0KzjlGIoa1Zp7vt1ukvDwCMws=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=GausBS9myr551IIKuM0hcpf9tnA8i2o6HNOB4bZMvCkrIeKdK7hNySD2gQfJIxG9y
	 R3IOkikODYHx3xQs19YJ9uDtzOv9j2Ihdn9dlP44oujNHbXeW1klSArlMoNMh2OWa7
	 ACuSadjkBs6wDURtgE44P4TnW01BSWtPogLOHznU=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D78C0F8075E; Fri,  4 Dec 2026 20:41:02 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 5A169F80765;
	Fri,  4 Dec 2026 20:41:02 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 038B9F80587; Fri,  4 Dec 2026 12:31:35 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796383893;
	b=PBfPc/dcu5uzqvLnh7WNLx+88jIc/r9vEGZW7zKVa9EDaeh9bMXQx2vwx3qriI666QD0
	 R8li5u2pNrvMK7ll/7CBGDg+OGnjfVHf5n3FOE6LASweEcx7kx2+9IU3GA3FYIz0QdWtI
	 MP9G7oqAey5leNHr5h4a8Y9zL47yxS+ax8FbQFcYSaRcEJM+J7hVCCe8+H5tn6NWPsMew
	 9oB7p4HbinOmn4x5yQi8S7rAAkoIJ5t2jliamorG6drA7KTRNXSQs3yG0PtSIioTpE5PK
	 XeUHsQBKBlFqrQ4r9LWwQNbJ6Wu1V3C6pLYEBaVamQEToZphkxRbTgI/Nm/nND2mmnA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796383893;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=zLxIbEe9jjPd8rToJX0KzjlGIoa1Zp7vt1ukvDwCMws=;
	b=rW1F71xNqZaWC7e8Knh8jcXUTf6sm6mjIvxsgzYjN3mFUmdKr4Io/GWYBTtUpj9lh/ip
	 rgyXQlHkVUVIEe5y3/Ywc/QTxEouglu0YoP7HlXoRJJGgB3gGCQf2hg/crzelsWP60XgP
	 /ZIigDnJjUuLYthltCqzcmyfiS4FTZfGtc23oJmag/kyrQWG3mp2UN/zoxYu+E4TQch1T
	 YDT+P9nUTN6aeOPepEDT+uj45lKPdIguPcZer5TmMLaylJQcsJqUaUdu30hF/TAW2DOl8
	 2L8YrCqZsCLDjaAVIsLl5N9IGEJm7pE3rfi3i5TtP+/ulDeTCnHX/Xjps45jyB+AdeA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=B7keVwQe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Lh+g5D4a;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 63345F80185
	for <alsa-devel@alsa-project.org>; Fri,  4 Dec 2026 12:31:32 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 63345F80185
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=B7keVwQe;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Lh+g5D4a
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4BIdpr2471565
	for <alsa-devel@alsa-project.org>; Fri, 4 Dec 2026 11:31:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=sdHfAwVsSM3
	RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=; b=B7keVwQeBQ6DmPKpDIOc2r8HzMN
	qrjdwK0y0F5zBUHnH4qrHg6gA0yID1PXIxu8ne3GG1p5mS2OWra2dlkciX+kq51Q
	MPInGCU4/Q3n77E0fOlUdQVs1q4eAH0Z25LIGJkoUQ0e+LAunxi9WhFxSPwYK+O0
	B+xgXczE4Vm14fRsz4QaAL/+4JHqkLX7nXBJ0gPTR59K39W2KSlMWUhapak5Sd/X
	O47fQ/A0XSYVZvNjq5PlsjFq04gCrTySB56lyquAztjt621WaqMrbffLKLADCl6X
	dzBbTpWiMfdta95IzzQ01Z8ePy02toE0dYlIEgQml2jUmP9AnULkx5q2jBw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xs46d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 04 Dec 2026 11:31:30 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-949dc497896so87958985a.0
        for <alsa-devel@alsa-project.org>;
 Fri, 04 Dec 2026 03:31:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383890; x=1796988690;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=Lh+g5D4anZ5O2jEqJu1uQli8rc6yRxrn/jLd7J+BTH+bNOjrHXBBWcxA08AFo/uo51
         o6luuu99gSclwUMhmoEko7lzyWezLxy8Rw6N4/lvwJmbi/fRJUX4KOykHZloYxMCcStb
         NNQdb0aYm4pWAoNq9fe1We2w5Xp8KTD9woDYae8EjsSuSNaB/aW6w3XaP1aIcW0EafJO
         spq7wZ5kJ39TIpZlPSwL6xEjPqMw2R+sO+cB7FuBVjUhabFNZKsB5/1mnonbKsCexuca
         dNbZDYDUjX9III/N9dBZ7wj/8bkeRZdeVIRbky2vj2UAZXWIdRpoYOQ3RejezNV0ZIQV
         2Egw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383890; x=1796988690;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=L/t5Pt70r75qdmXINdiAkvYi8HycnHXgEZdt+OQevRYug0p8U9vci0XuP1wQlU9abT
         BSGXDRdZAuOnhW1e/5jyTx65Wd6muMI3dwftanLYSv5qqVxFDJa4Qqif4+6NMqLeMSzK
         hzeNYCAO/WtGziQ9hKXd/tA4WKp3d7Nl1kVrLbHDt8x8Zde7+yYwWY/amceba6PwoRQs
         ODv1Ffr7mOllMqrs1eOZghfFwxh+wRHjfvk2rIlKxsnJ2Xzw3vvMlS53m1nWe6ufec/B
         QGvF/oTS56MjJIJrq0wIzwV6Rq6Tsji5eWVfYkrUYsM/761eMQpYW8JNSMpblmDR4KhZ
         Iprg==
X-Forwarded-Encrypted: i=1;
 AL+hErHdv7xmYmOm70aDalYD5sTPXpGTboIa10GUM+PbBJrTrGQUiL6ihB0Y1IsmKATVsZPN8xMjzuEw61v7@alsa-project.org
X-Gm-Message-State: APuU4Z8jRHSyZKcTXXZVzr+1Q9tzUHRdvFC13mQDDQe1EGhFrrUdD2bX
	WKrd/tCJeOILKX6+P3XVVUHNyQ1JH2G7fbtRW+hNsXe6XGQw7Q8U32KgWlQ5eqWC1XgjuwCfAFr
	6q2YOIrRCytN6TImQdea00MxffbtPt9CVAZKmznA8KCHhYWv4Xigin0wZV/n/TY3GRg==
X-Gm-Gg: AZFdTZcxgt9nTGeaMgE7dou9RuESQJE+VB1E9cYA8UAgMkK6+smyasbxgX9clhhLAmf
	0lAdx2tJuFRZXbNB1isWkdq7OSNINiB5yn7T0C9RBZW/9qIiz9U5DB0c3/qagNHMKVuFB6L/ATg
	t1oi4oEPoA8Z4jh5oSsK6qyI2PJKu16//q5nvL5rv/8pIK/o9J7P2muHMbJeZg6tl89eqL+lFDK
	AQzlZ8yOGZOh7Ghfvwu0vjtS9RJmzNqT3yCblNSJ84JWV2FOyDof7s9n5DsUCYWxEMg4h5DmzSK
	gF5espUh+uY9Nvbu7H+5Vj2I43C65aI95fX2eB6Zi1CARSQgnEBLXKm1EdaBik0+vYz7bbqeUU0
	EArieGVtI5dPpn7gU89xPie5r6bGQIa+peTChNWkR3V0Z9LTc0eTe0WpNysEoOGP5
X-Received: by 2002:a05:620a:488f:b0:949:70f1:de35 with SMTP id
 af79cd13be357-94a82688638mr236282185a.7.1796383890136;
        Fri, 04 Dec 2026 03:31:30 -0800 (PST)
X-Received: by 2002:a05:620a:488f:b0:949:70f1:de35 with SMTP id
 af79cd13be357-94a82688638mr236275885a.7.1796383889588;
        Fri, 04 Dec 2026 03:31:29 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:28 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v5 05/24] ASoC: dt-bindings: qcom,wsa8840: allow one sound DAI
 cell
Date: Fri,  4 Dec 2026 11:30:41 +0000
Message-ID: <20261204113101.1141644-6-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b12a492 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=kSI3p4Jxhxt2vPjtXf4A:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: _C2NYJzNPyo9OsB3pkHMFWV6866VD6h1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXxDq0/QyUo2rQ
 53oh2PqUO4SjBcQAzviqfc4/JUAOd50ipjsNlZpkjBSVz88hCIDuOvjTr2s7Z3WNW+kxTUzzYnu
 35Wx2C9c4L2mz2cCHdNwpxzoGG3/U1ezOnAsobwy2fCmaEVDq4HSNXmW6l+K870n4VJtFyCIy98
 Mcd73icNMu3FQUUlEZoYukVfK6u3dr3vAfilp2b8pRT9k8iLerI8CVOrWYoain/eE60/pM40du0
 Bna+gwPwLbetsiTo3on+51iMflyhbpvQEOgbaXKsxLrpLgOtRm5lPrmY/4tn3AbMP8/pYrH9D3W
 LdNiynYKXIFEBChYq1hlAizMiRHAaqhr1x17iuX+2560hI1OoWgdWzyAw3jsJimpbBuazljkWq8
 BsP7e4tg0R1ikXxcLgJu90nhZgd1pLFFJ+e/2Hy2ExbjWNaY2eEHHKhxkWHLUdcc6hORRSj1J6h
 viz6EzP7giXB6qo4F/A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX9RnEtvL3S5Sb
 FfmXm4nMO8qzj9pxG3KkT+B/QB5jbc3VF+gplbwV2eUpgsCYd5HpNkzy7j39b7/YaO2Hk2Ww8e1
 jQnn4X4+82YEfFDUplIk7BZH1UjqtqU=
X-Proofpoint-GUID: _C2NYJzNPyo9OsB3pkHMFWV6866VD6h1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: X4UYXGYBDE4VDR27JJ3OKVH6CMAGF6LN
X-Message-ID-Hash: X4UYXGYBDE4VDR27JJ3OKVH6CMAGF6LN
X-Mailman-Approved-At: Fri, 04 Dec 2026 19:40:10 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/X4UYXGYBDE4VDR27JJ3OKVH6CMAGF6LN/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The codec now has a VI sense capture DAI next to the playback DAI, so
boards which wire up speaker protection need to address them separately.
Allow '#sound-dai-cells' to be 1 for those, keeping 0 valid for the
boards which only use playback.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
index 866c5e780fb0..42ae6d60a874 100644
--- a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
@@ -41,7 +41,10 @@ properties:
     maxItems: 6
 
   '#sound-dai-cells':
-    const: 0
+    enum: [0, 1]
+    description:
+      Must be 1 on boards which use the VI sense capture DAI, so that the
+      playback and capture DAIs can be addressed separately.
 
   vdd-1p8-supply: true
   vdd-io-supply: true
-- 
2.53.0

