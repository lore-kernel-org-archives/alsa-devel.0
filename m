Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A807606A681
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=aS8HUig/;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kEBWxSdv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NnVTDLXY
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id D894360396;
	Wed,  2 Dec 2026 11:48:40 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz D894360396
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208530;
	bh=4z7ykW8Gubi9VzUt+xhZdUskpL459q87YDTyifEP8UM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=aS8HUig/9VQKlay8ANlmjnQCdwoaAjpk62UgTU2G+oOR7mUvL3ewANK27puaN9uD3
	 Ipilv84z8w10E5QRPs5ZRLzUDPeZ0wuUtXDZjJzKQqKZrnEnOZSVL04zAgk2TukipQ
	 97Xv3sA7Ga6uUfmuVWFnO6qgw6TyUegjRAVy6JcQ=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id F3E34F89A3E; Wed,  2 Dec 2026 11:37:34 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 34908F89A36;
	Wed,  2 Dec 2026 11:37:34 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 4CC70F805EE; Mon, 30 Nov 2026 22:23:52 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796073829;
	b=bFnh/axxUidoEAwt7d4FJ3MNb2/0k9ffJLMKGiWVJTBDUiGfCQHD8JuHp+k2VbJ3Wo5x
	 JER53PDYiHMXLn95ZaCBvE1frhHfmOQ90QrOO9bNeMLYUJE5sQuE6AxnJ0/nfReVTSBfl
	 yI1VFEnxqLKe4zAkn4w958EJ5mSkpIndQkmVOBVn/iIRh0WjJerJ9f7fuUzS5dFdaLseY
	 NKeZDB/RSU3k7hkMccKszWrFnCKcm5S0yPimY0qTn2CJDJX3z1EQO0ScxhD9PMOmmezWZ
	 Ocn8UxWlJSy+tvdmwQNHh8XAEpYzyl3/bNiLT03pPuc2ntTHGqXZCEuO2u/pc3sJ7gA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796073829;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=4z7ykW8Gubi9VzUt+xhZdUskpL459q87YDTyifEP8UM=;
	b=AihKARatLLH301UuQ75EYjl3URUbcOyvUM01OdTZ36hK2/qLnt2BgdHagqAKA/Tn0yJa
	 EiBgy3vyu+KbL56nANWhsSNK2P/0Y/U9YM9VotUYAgP6COG5JUbgoLmb4mWRZQNvWXwTh
	 vArHHnNFrth08V0I3gfxCFRNDeOj2UaYkcv2bJv3tw3InHBQaKfmhlUEHxphIhbN2TsDq
	 M+C72WAdBb8nLOM4nkGpjF1Q3aAak4QQKLN6LJ8WRxUq/8Xvkz8izRHBX07mmSRkDlPGo
	 0SeclRnkCd0+X/tVlvuAW1X1NJXGzC7q1hJ2qHBjKSwH/AVgijljB6i/V0wU9RtoCeg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=kEBWxSdv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=NnVTDLXY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 8A956F8021D
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 22:23:48 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 8A956F8021D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=kEBWxSdv;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=NnVTDLXY
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQDTN2820217
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=DPSuZBKEHsB
	ttV+8gV20FedpN+Hq/mAwMV4aFDPfRZ4=; b=kEBWxSdv+J6vdSO2P2KvMRNXY8z
	d9DNbt2EHfDbVa74VRTyH+0YfPkDfTPnaYSr96Ds2kdUGcXdwtfP7KPepquOTmnz
	ImSHLMpM6PFcu2+/LCawP2a/xYPEVB9ApR2H1uW0eO7kUGsj4dTapnZ1KIlM7Yql
	jB0MpZcW76Tg670XumJKxUG9cdkNqMhA9mWPzbyvgxE0zh+Dhgl7utg7dVCxMdh0
	IFwQ3k1+IKnzsuLC9tEN+T9sbSeyTdmYo7jGMuYFf7Q4U+XP+ACLICzdSDi/h0ab
	OBbLY3JPjiCuRYaD1T9AJpdY/K5IkE5ba2+y+BREzl4QLwC+KDNUQpHL+iQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dtpq8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:46 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94a1db3cd3cso527847785a.0
        for <alsa-devel@alsa-project.org>;
 Mon, 30 Nov 2026 13:23:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073825; x=1796678625;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DPSuZBKEHsBttV+8gV20FedpN+Hq/mAwMV4aFDPfRZ4=;
        b=NnVTDLXYzjlemhYe+hcX7oROc7OczvQ5kyMHSJE3FK2+BUfwI/RA/KPRY3JyocdWyj
         8vdPMXZEtUSSADfn0ebwuYpq/uASv3vpCzj+oaR6vPY71L7uMmYHzR5RCQYqiXjp9mrP
         AUik+hQO5htK1gkW8mRw1PHlDAh+kIkmM8X4ThBguoN6i2HPqhbzEdT9hJiURLGrbsfB
         NK9WnMmbfAeChO6H3lpyFEtxbv2PTq8r9bPgWT78q1YLcUfTk534Qt/GIpkdKRHc8Uuq
         0/ULZSZgr/ZpjqKYeUsCosjezSP/wZfBXaEcOpQZASyCbpytF3UoglMXmPcC+29MBfj3
         SSdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073825; x=1796678625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DPSuZBKEHsBttV+8gV20FedpN+Hq/mAwMV4aFDPfRZ4=;
        b=JVAU2Vl6B3rlOwIXxHltIN6EY2POTT2vOnTX+x5Naizh3g6MMEe2ulvJP2MT/ijQ4H
         NSJxSC8Z7VBTHZSGaNCgLLcPXMsBW0fM1baTfdAyKqcrXrM/L60To94rwv6WwJqzLWVi
         jJ2RccCamdn3b54OIGbXDta0gWu1nKBNRlt9xoBttcvhC4GjM/nd6TirsjaFbr0yY1CS
         3LsymkOH25yFEr7VZFLlFs8PrX4p2gZAu/hdSMopXIMD4mwhOUBHObjv2SLK1aPuLAj5
         BmoFei0yBxGirZFSRovCLDDyGUWXPJGTB95zU5GlgxDIzxPeKJF7MRZlVeJ23E1ZI2Nj
         +PHA==
X-Forwarded-Encrypted: i=1;
 AL+hErEsSo17IxpnpHmyBZwOXjqrSHqeGh1qi0u7QAm8FeHMGNcT8T/nlLVHU+71Bv4hrDNl30MCEbfykm7y@alsa-project.org
X-Gm-Message-State: APuU4Z/yPvGTlSMbZ+mxlUk7KsypYKtnMWk8KFBIbhIUiu1Fdw6if8h+
	T3V9GvpzmzIhESBZ1lbaZiGd59/1fcwAIFXnfFgI9mboEWqsJaFhrCg4ueNrcELy+51CbqwqWS/
	zlpMR3ly4ZcuisK0gb83LkqPaeuQMT0fo3uYJ0h7I+t2aCumplM3cSai0QzCDL9i6BQ==
X-Gm-Gg: AZFdTZeYVL5VipfetdOH6hF8Dnhm7x360yA85Odsv8y9MdakmqHkVXwhfEoqvhIrLlR
	OtDrWDpEUGzhlyVqjJg9Te2m5sdMtl/zjGR2Fztnf4p+pmN8mecvDT7R5BQDRDDW38+xo0HfN5m
	0e3UT3kbKN8VXgHt2TBpyYqeyBNZnBMLTfjcdrh1YtBNlkogyJudUegZITaIGnxWONDLFNnbMp8
	0fDrPXyWDioM8/nSxySWCXsk11lwXcgm4mRA7Qp8HVN4lz6VO/yQ3JJTitvPD8kuaCKQKjZtg5N
	IZCN+8PSAFmmWPwiKhSVsFxm3pt21GAKdRAcsJYERiYluXRrqnYgZ7vTp1vawGOBlHE1edJXzDV
	zpNpHbIORenQotwLilAdAYX0VIUOazgfu5LWXERqfJ2qVv1Oy/I1SUPP3meV7kT+I
X-Received: by 2002:a05:620a:4551:b0:93e:94f2:ada5 with SMTP id
 af79cd13be357-949ba965b93mr6195351585a.25.1796073825151;
        Mon, 30 Nov 2026 13:23:45 -0800 (PST)
X-Received: by 2002:a05:620a:4551:b0:93e:94f2:ada5 with SMTP id
 af79cd13be357-949ba965b93mr6195347285a.25.1796073824633;
        Mon, 30 Nov 2026 13:23:44 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:43 -0800 (PST)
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
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 19/24] ASoC: qcom: audioreach: add speaker protection
 calibration state control
Date: Mon, 30 Nov 2026 21:22:53 +0000
Message-ID: <20261130212258.7376-20-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: a_vm522B5_lYQ2FGyY87733keaj3qXwa
X-Proofpoint-GUID: a_vm522B5_lYQ2FGyY87733keaj3qXwa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX9zg1Rb4eJ0jg
 eOh9KkPCyF3ODba6flOs6FSAGiW0jB/DtooFZSt+3vjTp7WGR3piVzSrYhI6jmvN1o15lspr7y8
 kaNIt5YA9xEWkU55cd9HVBumNQXBSf2JiiVTraXrIo/5RVHtCHe4XkHfKrsP1ma/r4uzaYz3cLd
 An1Hbt5Ea5HGTgjfJRrLKSuhCogd5jJJHKn8QKSnLMx2qkp5Whxjq4Py0kwixnRY3Ju3IRVdk1R
 NsxBSKUCyay/LwqLssdYz8sUKJra2M6C69N48vkZzp9svFVn2Q74HyWqht4j5CI0BQ4HZQZsSij
 i4DD/bqlSCwXnh4THzDVw15CNCmdwenOeH/GF2DLqdErZcCxd5VMcPyXbPS/ETGgDpJeBRj5qzX
 Qq2ecpk2bX5U05VVeNbpeqd8mNqWA3VRYEW4hoS78Et9GRqlruYXwOEssTE//QYRzBR28/0ugNb
 4FGdb92/djJh4LEv0Pg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXyMHRj1R3Rpus
 eyMd7OIf09Q3heAxaoc1oEwsHgQp8VmEJBeb58aZpPGfAElRqnUmStYZjsfHPz6/QrLQlCd56sP
 6MP1v79ThpetyE4qF5lfwzGM4zNAUhs=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0de962 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=w_sgUqFDBmVKUPfu87UA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: ZAMS3MIQJPI6B3I5RUV2PP2T3RPTZLCV
X-Message-ID-Hash: ZAMS3MIQJPI6B3I5RUV2PP2T3RPTZLCV
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:34:52 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/ZAMS3MIQJPI6B3I5RUV2PP2T3RPTZLCV/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Add a read-only "Speaker Protection Calibration State" control with
each speaker's last calibration state, so userspace can follow a run.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 60 +++++++++++++++++++++++++++++
 sound/soc/qcom/qdsp6/audioreach.h |  2 +
 sound/soc/qcom/qdsp6/q6apm.c      | 15 +++++++-
 sound/soc/qcom/qdsp6/topology.c   | 63 +++++++++++++++++++++++++++++++
 4 files changed, 139 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 789f9fc3c979..0a6c881f5cd4 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -23,6 +23,7 @@ enum sp_vi_cali_state {
 	SP_VI_CALI_RUNNING,	/* Events arriving, none decisive yet */
 	SP_VI_CALI_FAILED,	/* Run finished, no usable R0 */
 	SP_VI_CALI_SUCCESS,	/* Run finished, @r0_cali_q24 valid */
+	SP_VI_CALI_ABORTED,	/* Graph stopped before the run finished */
 };
 
 struct sp_vi_r0_result {
@@ -32,6 +33,8 @@ struct sp_vi_r0_result {
 	u32 num_ch;
 	s32 r0_cali_q24[MAX_SP_VI_SPEAKERS];
 	u32 seen_states[MAX_SP_VI_SPEAKERS];
+	/* Last calibration state per speaker (enum vi_calibration_state) */
+	u32 last_state[MAX_SP_VI_SPEAKERS];
 };
 
 static struct sp_vi_r0_result sp_vi_r0;
@@ -1658,6 +1661,21 @@ int audioreach_get_sp_vi_t0(long *vals, unsigned int count)
 }
 EXPORT_SYMBOL_GPL(audioreach_get_sp_vi_t0);
 
+/* Latest calibration state per speaker, 0 before any event */
+int audioreach_get_sp_vi_cal_state(long *vals, unsigned int count)
+{
+	unsigned int i;
+
+	guard(mutex)(&sp_vi_r0_lock);
+
+	count = min(count, MAX_SP_VI_SPEAKERS);
+	for (i = 0; i < count; i++)
+		vals[i] = sp_vi_r0.last_state[i];
+
+	return count;
+}
+EXPORT_SYMBOL_GPL(audioreach_get_sp_vi_cal_state);
+
 int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count)
 {
 	struct sp_vi_r0t0_cfg new = {};
@@ -1744,6 +1762,8 @@ void audioreach_vi_calibration_event(struct device *dev,
 	for (i = 0; i < num_ch; i++) {
 		u32 state = cali->cali_param[i].state;
 
+		sp_vi_r0.last_state[i] = state;
+
 		if (sp_vi_cali_state_is_failure(state))
 			success = false;
 		else if (!sp_vi_cali_state_is_terminal(state))
@@ -1806,6 +1826,46 @@ void audioreach_vi_calibration_event(struct device *dev,
 	audioreach_sp_finish_calibration();
 }
 
+/* A run cut short never reports a final state, close it out */
+void audioreach_vi_calibration_abort(struct device *dev)
+{
+	unsigned int i;
+
+	guard(mutex)(&sp_vi_r0_lock);
+
+	if (!sp_vi_r0.armed)
+		return;
+
+	sp_vi_r0.armed = false;
+
+	/* The DSP never reported on this run: keep the previous result */
+	if (!memchr_inv(sp_vi_r0.seen_states, 0, sizeof(sp_vi_r0.seen_states)))
+		return;
+
+	sp_vi_r0.state = SP_VI_CALI_ABORTED;
+
+	for (i = 0; i < MAX_SP_VI_SPEAKERS; i++) {
+		u32 state = sp_vi_r0.last_state[i];
+
+		/* Slot never reported: not part of this run */
+		if (!sp_vi_r0.seen_states[i])
+			continue;
+
+		if (sp_vi_cali_state_is_terminal(state))
+			continue;
+
+		dev_info(dev, "VI calibration channel %u: aborted while %s\n",
+			 i, sp_vi_cali_state_name(state));
+		sp_vi_r0.last_state[i] = VI_CALIBRATION_STATE_INACTIVE;
+	}
+
+	dev_info(dev, "VI calibration aborted: graph stopped before the DSP finished\n");
+
+	/* Edge-triggered: the mode auto-returns to Normal on abort too. */
+	audioreach_sp_finish_calibration();
+}
+EXPORT_SYMBOL_GPL(audioreach_vi_calibration_abort);
+
 static int audioreach_speaker_protection(struct q6apm_graph *graph,
 					 const struct audioreach_module *module)
 {
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index fb3f2f61e2b1..4db93c7f8829 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -1141,10 +1141,12 @@ int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int
 int audioreach_sp_register_speaker_map(struct thermal_zone_device * const *tzs,
 				       unsigned int num);
 int audioreach_get_sp_vi_t0(long *vals, unsigned int count);
+int audioreach_get_sp_vi_cal_state(long *vals, unsigned int count);
 int audioreach_add_sp_telemetry_controls(struct snd_soc_component *component);
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch);
+void audioreach_vi_calibration_abort(struct device *dev);
 int audioreach_compr_set_param(struct q6apm_graph *graph,
 			       const struct audioreach_module_config *mcfg);
 int audioreach_setup_push_pull(struct q6apm_graph *graph, phys_addr_t bphys,
diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index c410e2f6e6a3..35daf763287c 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -815,10 +815,19 @@ struct q6apm_graph *q6apm_graph_open(struct device *dev, q6apm_cb cb,
 }
 EXPORT_SYMBOL_GPL(q6apm_graph_open);
 
+static void q6apm_graph_abort_vi_calibration(struct q6apm_graph *graph)
+{
+	if (q6apm_find_module_by_mid(graph, MODULE_ID_SPEAKER_PROTECTION_VI))
+		audioreach_vi_calibration_abort(graph->dev);
+}
+
 int q6apm_graph_close(struct q6apm_graph *graph)
 {
 	struct audioreach_graph *ar_graph = graph->ar_graph;
 
+	/* Covers a graph closed without ever being started, e.g. on prepare failure */
+	q6apm_graph_abort_vi_calibration(graph);
+
 	graph->ar_graph = NULL;
 	kref_put(&ar_graph->refcount, q6apm_put_audioreach_graph);
 	gpr_free_port(graph->port);
@@ -854,6 +863,7 @@ EXPORT_SYMBOL_GPL(q6apm_graph_start);
 int q6apm_graph_stop(struct q6apm_graph *graph)
 {
 	struct audioreach_graph *ar_graph = graph->ar_graph;
+	int ret;
 
 	if (ar_graph->start_count == 0)
 		return 0;
@@ -861,7 +871,10 @@ int q6apm_graph_stop(struct q6apm_graph *graph)
 	if (--ar_graph->start_count > 0)
 		return 0;
 
-	return audioreach_graph_mgmt_cmd(ar_graph, APM_CMD_GRAPH_STOP);
+	ret = audioreach_graph_mgmt_cmd(ar_graph, APM_CMD_GRAPH_STOP);
+	q6apm_graph_abort_vi_calibration(graph);
+
+	return ret;
 }
 EXPORT_SYMBOL_GPL(q6apm_graph_stop);
 
diff --git a/sound/soc/qcom/qdsp6/topology.c b/sound/soc/qcom/qdsp6/topology.c
index 0e28c68c735d..a19efbb889a8 100644
--- a/sound/soc/qcom/qdsp6/topology.c
+++ b/sound/soc/qcom/qdsp6/topology.c
@@ -1548,6 +1548,45 @@ static int audioreach_get_sp_t0(struct snd_kcontrol *kcontrol,
 	return 0;
 }
 
+static int audioreach_get_sp_cal_state(struct snd_kcontrol *kcontrol,
+				       struct snd_ctl_elem_value *ucontrol)
+{
+	audioreach_get_sp_vi_cal_state(ucontrol->value.integer.value,
+				       MAX_SP_VI_SPEAKERS);
+
+	return 0;
+}
+
+static int audioreach_info_sp_calibrate(struct snd_kcontrol *kcontrol,
+					struct snd_ctl_elem_info *uinfo)
+{
+	uinfo->type = SNDRV_CTL_ELEM_TYPE_BOOLEAN;
+	uinfo->count = 1;
+	uinfo->value.integer.min = 0;
+	uinfo->value.integer.max = 1;
+
+	return 0;
+}
+
+static int audioreach_get_sp_calibrate(struct snd_kcontrol *kcontrol,
+				       struct snd_ctl_elem_value *ucontrol)
+{
+	/* Trigger reads back as 0 so alsactl restore of a stored value is
+	 * a no-op; writing 1 arms a single calibration run.
+	 */
+	ucontrol->value.integer.value[0] = 0;
+	return 0;
+}
+
+static int audioreach_put_sp_calibrate(struct snd_kcontrol *kcontrol,
+				       struct snd_ctl_elem_value *ucontrol)
+{
+	if (!ucontrol->value.integer.value[0])
+		return 0;
+
+	return audioreach_trigger_sp_calibration() ? : 1;
+}
+
 static const struct snd_kcontrol_new audioreach_sp_telemetry_controls[] = {
 	{
 		.iface	= SNDRV_CTL_ELEM_IFACE_MIXER,
@@ -1557,6 +1596,30 @@ static const struct snd_kcontrol_new audioreach_sp_telemetry_controls[] = {
 		.info	= audioreach_info_sp_t0,
 		.get	= audioreach_get_sp_t0,
 	},
+	{
+		.iface	= SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name	= "Speaker Protection Calibration State",
+		.access	= SNDRV_CTL_ELEM_ACCESS_READ |
+			  SNDRV_CTL_ELEM_ACCESS_VOLATILE,
+		/* Last calibration state per speaker (enum vi_calibration_state) */
+		.info	= audioreach_info_sp_t0,
+		.get	= audioreach_get_sp_cal_state,
+	},
+	{
+		/*
+		 * Write-only edge trigger.  Writing 1 arms a calibration run
+		 * for the next (or current) WSA playback graph; the mode
+		 * returns to Normal on its own once the DSP reports terminal
+		 * state, on graph abort, or on the watchdog timeout.
+		 */
+		.iface	= SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name	= "Speaker Protection Calibrate",
+		.access	= SNDRV_CTL_ELEM_ACCESS_READWRITE |
+			  SNDRV_CTL_ELEM_ACCESS_VOLATILE,
+		.info	= audioreach_info_sp_calibrate,
+		.get	= audioreach_get_sp_calibrate,
+		.put	= audioreach_put_sp_calibrate,
+	},
 };
 
 /* Kept apart from the topology SP controls, so FEs have them without it */
-- 
2.53.0

