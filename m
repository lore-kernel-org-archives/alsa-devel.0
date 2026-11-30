Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C079606A687
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=b9cIlreG;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MeZnCiRU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V1Ey/CQk
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 68800604E7;
	Wed,  2 Dec 2026 11:49:49 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 68800604E7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208599;
	bh=xgKenf9M64myubzpe5Vj+niZoZ7gJcEDhr1ZS/Vl1UI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=b9cIlreG6tzvfP1Jd7hCAJC+qghScp7gFeYCZD3IGiuHFuqzmK5tCviY7sGYOiCHc
	 bYP3rHOTQCA+Tz1NZVR457EBdkCbYYMYtIUUNTEPk1zlCu4KaYKoi6sXwRmGsNmO/i
	 VuaZtV4dTwv3ZZLpuebYvw4BoHFfoxaXyCCaknw0=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id AF5CBF89A9F; Wed,  2 Dec 2026 11:37:53 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id BEE61F89726;
	Wed,  2 Dec 2026 11:37:52 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 28FE2F8025F; Mon, 30 Nov 2026 22:23:54 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796073832;
	b=NxULfVBkE7SjRdSF97OsSPLF3Ud+p3xJkvIGcbbdsC7zUqA8JMw4w73Wmyo79e5RD8gQ
	 1oDdLBcW9JGe2zfT9PvIiqcIojpcYHdgSou59cepXyUE2jcyzfh0AJ77xbFk+vWMiGbHQ
	 C1HciCrLN0KpslSzFM9bKhG9ffAVETYcwR+H2YwaRr90c+jiykYS3TlEYItFniv9VSiFk
	 fbv/faJecQT2/QbMKKjYkbZrLgHM1jtYwhFAXuqPcmuP+Rx3KoBYRcykt5KHPGRpRDhqh
	 6W8Athg4l4vcqdw7CJZ8Df+TdJHZb5iOyO+vPVVOmcEBn7lRmbzakPUf00fwsdh8oYw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796073832;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=xgKenf9M64myubzpe5Vj+niZoZ7gJcEDhr1ZS/Vl1UI=;
	b=WGy4XhTdSyElRU8aynYew+B6iZFteTy4N/67r2pPzDRaa5nwmnrH28IDlnDUJFeFi84N
	 59H8s90DbeivEC2ZSZa7r2wmG4zALahgkrk9jxB/fVJmix0jTIIqZr7BzXuz05/PDiHr9
	 6L7XSOslrJgzrBJJCl3V8NiQnLpw8at0o7Fp6zRiCg2c8WeVr5tFLqmiaxiDS71VV8xFd
	 RCRIfQwZNMwZzJskHuhVhIyuld+vwLJQoJGRb2kuNylS0UP68dXyY01p/9Rxnbc8s8Tcr
	 b6COaowFqiEV83Ior7fzbFU2fVlLHXSAK5cqad3G2cnRWcE1dQud+6pkqnWRC18a7wQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=MeZnCiRU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b="V1Ey/CQk";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 75149F8021D
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 22:23:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 75149F8021D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=MeZnCiRU;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=V1Ey/CQk
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQM6E3186521
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=wgX1SDVgjT+
	JuUO2+RmGmUy8lTeZXxevsdaO3KUTgRQ=; b=MeZnCiRUnJJD4nP+NeCgOkubiLl
	p1i3wrrP9IRBn9uyecXr7YJHNd3hLfNV5SL7ufJjud6MLYt8I+qL274c+4fObXoB
	1EWd/gf/j0M0KlHZQWZn3GjKaL3vELHJ+RQxeYpuBfzknZG/QtY6fnt7NMe3j4Nu
	21kr7nfXQGYpFFfWCZVXzcDpg4q84Kf+pvvfKzS7+1jTX9YozDCwolu1pleOf8DO
	Oeq6bEcmR2jSI9TIVBIVMPLUDCa9Zcf3IVq3DLe7wwnTr3sdSMIV89cIKtXiY9vV
	V2pEqOapqJoS8BmDNmB60I6sxwsPRlgZOeVSVjLPXpc5vntlPVlLTUoyJ/Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfu9xd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:49 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f32050e72so2363346885a.1
        for <alsa-devel@alsa-project.org>;
 Mon, 30 Nov 2026 13:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073828; x=1796678628;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wgX1SDVgjT+JuUO2+RmGmUy8lTeZXxevsdaO3KUTgRQ=;
        b=V1Ey/CQk+3S4EWzOqyhjHh1Cf6IQWdvj3BGPuxWdZ/7oFeNrSqwJG3uGyFlJ0WJkNh
         N6TzjiZIgdjGVm/aXgao4nqz2NRpOG/T7DE9rgLjWk6pw8OdMK6JCAG8JdOlbr3wCUjM
         6B06MLYLDHy0UctOEkFo8cIfb2H6o0K4Cei5VNZOCLAFxiOMmvbeYDxsM9cNW1IGEbYF
         EQrgB/ViorJjlPfl8AzcpY9ofzFRYtiExVw+7k/2pEubzyWoxNLIfXHpbl0zveAbi0IV
         +vQpK+ntZqc0vgytLq2RpmWV0krEz5u+WOLcQ2vD/KgiaLpRDi8PDU4Llo1hEL3hLhvW
         Z2dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073828; x=1796678628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wgX1SDVgjT+JuUO2+RmGmUy8lTeZXxevsdaO3KUTgRQ=;
        b=NGyOM//zBXE4s2g1bzcZnKxBdEAhphtc2Wy0XLHDwSWs1C9BvRiBegWvl1htYxFzPr
         sF0JKgJ34gIYYh17btlSMQLWmoF5PEFK8mC2Ew1BdPwMhZboLtm/I8GyC4WYI0gi44p+
         xD7koHxyWo9u0sEPUkgc26oVdW+mFDsLEiyTo6J/QGol9sLl/ifEOr17hChurZ4Q5I8l
         RhebOCinkYBqIKZtUglDZ7covsJ8578wxxeXUnmRXIxeFRo5/3lpI5sRFcAYJ/hBrdgI
         7U8MMLObqaPqdpA6oLciqVbx2uYq1qWoUZ9csAQ0nEqJPBrJVYW6CsIotPQMEMGmXDlv
         4jWw==
X-Forwarded-Encrypted: i=1;
 AL+hErEfv/D7pd1Bjiq5oynzBImvn90DE1I2Z+DWpMzySt4e7cjaDDSIOhYlAlugEpgwcwEIvkqwc86InOFL@alsa-project.org
X-Gm-Message-State: APuU4Z/hL1Kb21k5mwv3E9nRGjVQJ6xcfU/pXP2jKjOICtBNWmzFulc4
	NjKTJQoGXN4tsC6yGmMiyGjj9KbkpZzVWdAigBB4e0Ub/5ceNojz6r7NefB1qf/kOLZD8DNrxBB
	IumWu2nNI+w7AGcLaandY5IN6DGApKj9xnex1QyCX6SOfCQknrJ4XfYaVf7Y65544Wg==
X-Gm-Gg: AZFdTZe7Xd+A2V4eUaBvBUM0c+vxXZhGk0Ud/8eeNzPM7RhnKERe1sJzfdyUGushZ8N
	+333oJQE+v9eKf3I14BRBXmNAoVjMBDvFSMpnKfrnvMXlXCpMrgWWo2XYjav8EVAbItegKeAD5q
	+hr5UPd51LRLf+/PcnZiippWmYZxlfKTqtDy8rjdHbDSGj/msZHpKK4a60WtRrpXoOV8ABC1Q5s
	nfurGfmquYQra92an5pSuKOxsEWpZQ+0+8oTgHqVb8PxarXe0h2zXdKr/RFr4I6dMW2mgK394+B
	gcocXvSyrMrmKLwBTGdeBrDhWLiNnFlhHFxLEIKb0ns9DSDcV7Cw9XsqtIa3uFHbW2QVumjuKs8
	tmCTAtJlMbBBO1bQ2TjF4kaaUkDEto5vDa6Z9sYANhUFRSA1Lk33x3FeULVp6q2bS
X-Received: by 2002:a05:620a:460b:b0:93e:fa30:f1da with SMTP id
 af79cd13be357-949ba9e95f8mr6145166685a.45.1796073828187;
        Mon, 30 Nov 2026 13:23:48 -0800 (PST)
X-Received: by 2002:a05:620a:460b:b0:93e:fa30:f1da with SMTP id
 af79cd13be357-949ba9e95f8mr6145161685a.45.1796073827685;
        Mon, 30 Nov 2026 13:23:47 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:46 -0800 (PST)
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
Subject: [PATCH v3 21/24] ASoC: qcom: x1e80100: register WSA speaker thermal
 zones for speaker protection
Date: Mon, 30 Nov 2026 21:22:55 +0000
Message-ID: <20261130212258.7376-22-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX8+3w5/xqG1eJ
 gwafCvvlusoC93FgyzkmUOjmJoqI5SsdYB24tJupeduyno1oI4GZ6VCdHr9w6JKY+S4Iw+7QumS
 oud+TJ5VK3JvDzoY01eW0xYjiCRFcno=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0de965 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=OvuEwESikzyZ2nAUfTIA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: lBirNAVfYqQfEb5PvCgzRrJXViqtEveB
X-Proofpoint-GUID: lBirNAVfYqQfEb5PvCgzRrJXViqtEveB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX/vOAqlwhdngT
 WImrnwdNKBOzBasD6IcLHBSXGvXqEKzhoGN8OYssO69tB27JeDtBz+rsybVELez4lgMXriJ2kAn
 HTLEapJ9Vmrl7TNK1hPW9Tl+cif7idRmhwsOG/+oqorbYmS/nkmfGwuzhMd7q9UzF2JUftDEdLT
 4RubZ99FDj0FO/CCuizthpNoNJx+FtnY6IsYVmD6JXeZseRH6YZlxP2gYGTf4I+rQ7SD3auHWPY
 v0v61CHYTOnVmkGRqfCFC7+5kQ3DypDQiF1dMoN1NEVfwVQ7ZXu+XwsYphjtoEqN80VxUk8obay
 WTGg0XWBDlz9h2l38RZzVKB2eEtRhktke7jY09NLS5BRTelxJZ1Y1pGnxW6e/TfjU/Gusr+EqSr
 6KRT4lldD32FvPI8pe7aygB/b3aUGjWx2+uCG88Bw/HAbNTS2CqBxANtjuZG8Ar+wN7cBjoKl2n
 PoNEacdPpLOlyv2vp0A==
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
Message-ID-Hash: NROID6ZLT2GW3P5LN6EHZHMMGMA3T435
X-Message-ID-Hash: NROID6ZLT2GW3P5LN6EHZHMMGMA3T435
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:34:57 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/NROID6ZLT2GW3P5LN6EHZHMMGMA3T435/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Look up the thermal zone of each WSA884x VI DAI on the WSA Playback
link, in DT order, and register them with
audioreach_sp_register_speaker_map() for the "Speaker Protection T0"
control. A missing zone is logged and leaves its slot reading 0. The
map is cleared when the link is torn down.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/x1e80100.c | 50 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/sound/soc/qcom/x1e80100.c b/sound/soc/qcom/x1e80100.c
index 3262fa39ceb9..9401d4702432 100644
--- a/sound/soc/qcom/x1e80100.c
+++ b/sound/soc/qcom/x1e80100.c
@@ -5,6 +5,7 @@
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/soundwire/sdw.h>
+#include <linux/thermal.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
 #include <sound/jack.h>
@@ -12,6 +13,7 @@
 #include <sound/soc-dapm.h>
 
 #include "common.h"
+#include "qdsp6/audioreach.h"
 #include "qdsp6/q6afe.h"
 #include "qdsp6/q6dsp-common.h"
 #include "sdw.h"
@@ -24,6 +26,49 @@ struct x1e80100_snd_data {
 	bool jack_setup;
 };
 
+/*
+ * Register the thermal zones of the link's wsa884x VI DAIs, in DT order,
+ * which is the VI channel order.
+ */
+static void x1e80100_register_sp_speakers(struct snd_soc_pcm_runtime *rtd)
+{
+	struct thermal_zone_device *tzs[MAX_SP_VI_SPEAKERS];
+	struct snd_soc_dai *codec_dai;
+	unsigned int num = 0;
+	int i;
+
+	for_each_rtd_codec_dais(rtd, i, codec_dai) {
+		struct snd_soc_component *component = codec_dai->component;
+		struct thermal_zone_device *tz;
+		struct sdw_slave *slave;
+		char tz_name[THERMAL_NAME_LENGTH];
+
+		if (strcmp(codec_dai->name, "VI"))
+			continue;
+		if (!component || !component->dev)
+			continue;
+		if (num >= ARRAY_SIZE(tzs))
+			break;
+
+		/* The name wsa884x registers its thermal zone under */
+		slave = dev_to_sdw_dev(component->dev);
+		scnprintf(tz_name, sizeof(tz_name), "wsa-%d-%u",
+			  slave->bus->id, slave->id.unique_id);
+		tz = thermal_zone_get_zone_by_name(tz_name);
+		if (IS_ERR(tz)) {
+			dev_warn(rtd->dev,
+				 "no thermal zone '%s' for %s (%ld); SP T0 kcontrol will read 0 for this slot\n",
+				 tz_name, dev_name(component->dev),
+				 PTR_ERR(tz));
+			tz = NULL;
+		}
+		tzs[num++] = tz;
+	}
+
+	/* Also drops the zones of a previous bind when none are found */
+	audioreach_sp_register_speaker_map(tzs, num);
+}
+
 static int x1e80100_snd_init(struct snd_soc_pcm_runtime *rtd)
 {
 	struct x1e80100_snd_data *data = snd_soc_card_get_drvdata(rtd->card);
@@ -34,6 +79,8 @@ static int x1e80100_snd_init(struct snd_soc_pcm_runtime *rtd)
 
 	switch (cpu_dai->id) {
 	case WSA_CODEC_DMA_RX_0:
+		x1e80100_register_sp_speakers(rtd);
+		fallthrough;
 	case WSA_CODEC_DMA_RX_1:
 		/*
 		 * Set limit of -3 dB on Digital Volume and 0 dB on PA Volume
@@ -82,6 +129,9 @@ static void x1e80100_snd_exit(struct snd_soc_pcm_runtime *rtd)
 		break;
 	}
 
+	if (cpu_dai->id == WSA_CODEC_DMA_RX_0)
+		audioreach_sp_register_speaker_map(NULL, 0);
+
 	qcom_snd_headset_jack_cleanup(rtd);
 	data->jack_setup = false;
 }
-- 
2.53.0

