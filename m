Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE076606A337
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=hgQRVPfR;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VV8XkmTA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OwMNZ9Sm
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 391E4603A9;
	Wed,  2 Dec 2026 11:37:12 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 391E4603A9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796207842;
	bh=1JOTGF94Fum+XjaThHT+3rzyFne6gvNr6KJxbcgBS4c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=hgQRVPfRvRn9EuSb+ZN05lt7YyA/RftSajHve1aUcJorBIFROOc/sucblCTVaAVwH
	 htwE9KYw4tdm3UP4kzUaHFhGKGSnf55zQ9jubx8GDsUWqiKR2eFfANqj9Re4CwOjxW
	 cd8xloUGlhLAH/Filz6MbQC6g3Br32riafXqIpZ4=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5A58EF89707; Wed,  2 Dec 2026 11:32:48 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id DBC41F89705;
	Wed,  2 Dec 2026 11:32:47 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 10D24F805C3; Fri, 27 Nov 2026 16:55:49 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1795794944;
	b=EX+Yb3x/finucCEz3RhuSBEDqvTmW4QqUwFvlUKvCINhfB4rl0gnQ4aKLjkhWEpdko01
	 KFHyoY2IxM7Wn0GHmird3E2Sox0+MUNtodFTtV6WLJOYSSfBVGOkFUqbvsdMabf6bMmHQ
	 KgP0wqw3JVWbVpR9d5OMMc1TbxiE2d10C0BnCOgd0sr9oRqvw42OWc1guGd1ZwfZ1+yOc
	 raw2T3s6mmGeBYQ3eRmCp/OImxxYNTFjeE0x1uQ3QCwqx0EIzlvZc10aocRYcGbvDOobb
	 RDJzo8YAnCYwEotNrLcWHFgHEBDMwREGDA1TS07UjBIt8O8m5y12ZtrzII/aXFqbHjg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1795794944;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=1JOTGF94Fum+XjaThHT+3rzyFne6gvNr6KJxbcgBS4c=;
	b=gKRH3kOs0CbwxQ3kvz/khZmuU7/yuOyHebo55DcvQmZsKlvLiCl/YWqmemOH/na24fDo
	 blC9SaDjMHmkIVW+0wbKXrjXtkwklsTrvEGJLRVv/Ofc/G9IzK2Imv3DHmyupxIspujbJ
	 3zsp/LdZDY4CNpVeW9MQymW7AK5sudNe5Pj+mv2owysvL9Jb2OdK209iKR3vmpwdsz/ag
	 jvIjyddqjN2bXbznYkhfTzhO7eg+rrg246jMdFTB9fIuAe1ysGocRsqp+vrr8XNmMvSKH
	 bfqLf97MlDyyVDPwcQJMRjr0Iqhnm2K8tXI4lIPoiEhHDBoVyjkI3BsBRV87EqVb2/Q==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=VV8XkmTA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=OwMNZ9Sm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 4AF04F80095
	for <alsa-devel@alsa-project.org>; Fri, 27 Nov 2026 16:55:43 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 4AF04F80095
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=VV8XkmTA;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=OwMNZ9Sm
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6ARFp3NE3328703
	for <alsa-devel@alsa-project.org>; Fri, 27 Nov 2026 15:55:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rG4kr1Dab3R
	Bza5xdIKbdkUSrFDK0iKFNsbeuPBvbQc=; b=VV8XkmTA2AIyfOcHypJJ0qWuqQz
	au7QkqKzUvtqdux6pms9+IN5SP92H3BP10OUVJFismpodw7Fp+1FnuU7df5bYIAy
	vzfhL/gejcpDitBFxjDZz1SlWTZiyJ8sEqb3WF7uEWS3HMvGvhwrDFqtEIengowY
	9JsOGz6ywojNwe/aG5NLmt0wdD9IgKXN04Hliv7HqvIO14aUoWLlZp+WvuVSSPQg
	rSdRqZLDI3o4XG5UgHRS7XC6Y5nkNYwtUQ9g0T7d2v6A64Qy52ib2w4ZRVCBf0+B
	3JIYrvYdz2IGplbi4i8gynSjJeDi2wdDQb/IonnQ6KXQ3R1n59+ki6/Uejg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j74gha2sf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 27 Nov 2026 15:55:41 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-9495af07676so1216990185a.2
        for <alsa-devel@alsa-project.org>;
 Fri, 27 Nov 2026 07:55:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795794941; x=1796399741;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rG4kr1Dab3RBza5xdIKbdkUSrFDK0iKFNsbeuPBvbQc=;
        b=OwMNZ9Sm2/lB/Zd9iMNukIWGOzayD4REH90lkw6BSEF2Swx36bmVs6AUA0sa6RbaoR
         d0zNdAwv1DwgoAytCu2UoKRyr43gK4qYio8sl566urrNZTWzGGinP953yGf7nN4EmT5c
         95PIblqgnOpGYQGbjKTtz9nh0VcuJMoy7YTuC1ZIpCq1/ojxfzabiwpxcpyhZg8wsBFZ
         zgx6eqLv087vjeKYfTUthtyFt/ugQLWoU6WeYzA3jFblJun6cmUoWlI3hplHN8OrvcTI
         xhvuaPKOrPjfhwhutDmn/4BCgghrrAkXVTiUk94vnRKs+uhWzmfkYYMfN+gSNP954JRD
         wvUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795794941; x=1796399741;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rG4kr1Dab3RBza5xdIKbdkUSrFDK0iKFNsbeuPBvbQc=;
        b=teeQGJyMXo/ghQtMgHtyohv7ZZIN4BB3a4uSi4OI10Pi8A/r6IxxqC3r7FSuL603y+
         L7CnwQvp9PcQAhoFlVmtGlaheSdaFh7gHOIt1VIVo0aLH8PsN+xpRdsDCE1KLX+SNDEG
         rwKwqSb0nh92jLldSqU/6VAdEiqg+tSBvkPR6+svFdsBI5gr+EMuTmpYNUmpBhgWBl1x
         vkoCXktVvvsaC243rSORyZ1jg2VOcGHAp6Y61cwcMpzWr23htuHxnT37OZcwrdJzavqa
         LVynLb8vJLwmYL6590T8Pk2/wIxmYzDnLuzxhMsDaDBxl2sauOhPVKbJrLx95tiSRb09
         Cipw==
X-Forwarded-Encrypted: i=1;
 AL+hErFQssABCIJd/JME0LSwoQ4grFhL3+7wGUmq16jIoivsGs/TvW+5Han3AyEvKcbglVmxeklAuQ1DqOA6@alsa-project.org
X-Gm-Message-State: APuU4Z89iEreQIuLXP+6pNZVFIXOr8YAfdJ2uVNPhPvOLgb5Yj5omr/g
	8hRrcsnCeYPKjEMQbeuv8GDREmEEt3piMZAxHM6Yw/wUN9ceQXiFlogd8MGaIbEExM1JgG9uFtJ
	nKSeDnzixvm/AcMLgu9rfj545GtzvhI387zO2CqeO+qejp8/mjnOyi1H71zn/Zll/OA==
X-Gm-Gg: AZFdTZfhamD4YGXV/shEdkkgVFntikbUHy4XkX8DbLff4Yg0PQq0Jyr5lm1jt+En6A/
	bfdc0xwHqv+OsaiKijd25T6otXFIg6Qv+OEe5NJinm+1wssfGIz0JGon0Wg9kxpNjmiFK0VbhTG
	coImsa4p9aKPVcnoIyFIbTXp7/Z8qn9DdD5qDE5CcEn/uMpSL4Cyf/ImNyPuXDsELZsAM42mkA+
	X8hQ3a1Susz/fk+GXeSAajp8dLgRnGRC787MBx7HlLH7gWwJ7rpDhdNpqW7yn8wzhpAXvu0qb+N
	6Liajf0Dde0UKNytMLCg1jws5yuw8sqYYjcEQWMRyTSXO/xAnJ4wwQAoVOeyXxBI9GFKFOyhz5L
	o7nPOJCq3mP6Paqae9FLXxX2gxcV/vY3qGULJPq9IgW5b0kwH63VqmEjxfmCyi0Vx
X-Received: by 2002:a05:620a:44c2:b0:945:dd80:75d7 with SMTP id
 af79cd13be357-949ba9a5803mr4563577185a.41.1795794941235;
        Fri, 27 Nov 2026 07:55:41 -0800 (PST)
X-Received: by 2002:a05:620a:44c2:b0:945:dd80:75d7 with SMTP id
 af79cd13be357-949ba9a5803mr4563572085a.41.1795794940729;
        Fri, 27 Nov 2026 07:55:40 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf6804sm47272636f8f.10.2026.11.27.07.55.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 27 Nov 2026 07:55:40 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: andersson@kernel.org, konrad.dybcio@oss.qualcomm.com,
 abel.vesa@linaro.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v2 5/7] arm64: dts: qcom: glymur-asus-zenbook-a16: enable
 WCD9378 headset codec
Date: Fri, 27 Nov 2026 15:55:18 +0000
Message-ID: <20261127155520.358909-6-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127155520.358909-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261127155520.358909-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI3MDA2MyBTYWx0ZWRfX+HA9pA9ioP+R
 SwXMI9/f/uSiB2SAOBVdJtuDpRYb0EfZ0NxQZuEAavdX+utLQzjKYLU9YP+P0HhaSZwwPOIOtAY
 eS8ARMkdnoH1gn2XpYgQ0UnxBMQ+7aw=
X-Proofpoint-GUID: mq40d5EDTlSso8Bo-70UXZqqb4t71oyl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI3MDA2MyBTYWx0ZWRfXwcX5vtq53xMP
 xPVYvBNibAvWOKuaYHivR1morjuBTe59sKrVxk4e/HeeyVZPGWDWHUpZtxE9kZteNlRlAlurNKk
 TyFsEKh/ceDhwQoptjlj4IUqy0j56/ymg0YSR7nUXpmr/RHJmQPqP+cyPbVwHeSkpzd6Acwuz7r
 bMSQf0fyfxTs5/xr9Cx/nZrlXu0uumQs0d/6cyrc7rQfjYLoLWswgQV8KjThCofm7vJzbOWjYzG
 /YZ9DmtPVppvmvmGeQeomQywhU40fCoMWi8JvYtL7iS5qNwyjzyOgm4Jbph83qxQmKdez1TL0hW
 8U8T1fY/KQIovy50jQ76UnpOGeNo4zvWC8zXx2l2o4L/4KaHJFgfgdX8xhyFzR6rrDlY9Z08nw3
 TWXNgOVjZhaHhVNNcqGZdj8nixp3GLe4ukPRX8dkbVyN8PHWs3/3rVy42lq91DEHghlKI+WDvku
 PfxUmDOF6YQO8RKzDTQ==
X-Authority-Analysis: v=2.4 cv=U5kHnuru c=1 sm=1 tr=0 ts=6b09a7fd cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=HoGlWSY98BlP11pXvYkA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: mq40d5EDTlSso8Bo-70UXZqqb4t71oyl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-27_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611270063
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 2EVECLNMQTU5BEY5CDJYXVEKSEFRLKY4
X-Message-ID-Hash: 2EVECLNMQTU5BEY5CDJYXVEKSEFRLKY4
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:32:03 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/2EVECLNMQTU5BEY5CDJYXVEKSEFRLKY4/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Enable the WCD9378 SDCA-compliant headset codec on SoundWire,
matching the Glymur CRD wiring.  Adds vreg_bob1_e0 as the MICBIAS
rail.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 .../qcom/glymur-asus-zenbook-a16-ux3607oa.dts | 91 ++++++++++++++++++-
 1 file changed, 90 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
index c253597b5a5a..3922d3eebdf9 100644
--- a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
@@ -272,7 +272,10 @@ sound {
 				"WooferRight IN", "WSA2 WSA_SPK1 OUT",
 				"TweeterRight IN", "WSA2 WSA_SPK2 OUT",
 				"VA DMIC0", "vdd-micb",
-				"VA DMIC1", "vdd-micb";
+				"VA DMIC1", "vdd-micb",
+				"IT 41 Playback", "HPHL_OUT",
+				"IT 41 Playback", "HPHR_OUT",
+				"TX SWR_INPUT1", "OT 36 Capture";
 
 		va-dai-link {
 			link-name = "VA Capture";
@@ -308,6 +311,38 @@ platform {
 				sound-dai = <&q6apm>;
 			};
 		};
+
+		wcd-playback-dai-link {
+			link-name = "WCD Playback";
+
+			cpu {
+				sound-dai = <&q6apmbedai RX_CODEC_DMA_RX_0>;
+			};
+
+			codec {
+				sound-dai = <&wcd9378c 0>, <&swr2 0>, <&lpass_rxmacro 0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		wcd-capture-dai-link {
+			link-name = "WCD Capture";
+
+			cpu {
+				sound-dai = <&q6apmbedai TX_CODEC_DMA_TX_3>;
+			};
+
+			codec {
+				sound-dai = <&wcd9378c 18>, <&swr2 1>, <&lpass_txmacro 0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
 	};
 
 	wlan-connector {
@@ -351,6 +386,13 @@ m2_e_uart_ep: endpoint@0 {
 };
 
 &rpmh_vregs_b_e0 {
+	vreg_bob1_e0: bob1 {
+		regulator-name = "vreg_bob1_e0";
+		regulator-min-microvolt = <2200000>;
+		regulator-max-microvolt = <4224000>;
+		regulator-initial-mode = <RPMH_REGULATOR_MODE_AUTO>;
+	};
+
 	/* Unused */
 	vreg_l2b0: ldo2 {
 		regulator-name = "vreg_l2b0";
@@ -763,6 +805,45 @@ right_tweeter: speaker@0,1 {
 	};
 };
 
+/* WCD9378 multi-master: swr2 primary + swr1 dependent (DATA lanes 2/3). */
+&swr1 {
+	num-lanes = <2>;
+
+	qcom,multi-master-mode = "dependent";
+	qcom,multi-master-peer = <&swr2 0>;
+
+	status = "okay";
+};
+
+&swr2 {
+	num-lanes = <2>;
+
+	qcom,multi-master-mode = "primary";
+	qcom,multi-master-peer = <&swr1 5>;
+
+	status = "okay";
+
+	wcd9378c: codec@0,3 {
+		compatible = "sdw20217011000";
+		reg = <0 3>;
+
+		pinctrl-0 = <&wcd_default>;
+		pinctrl-names = "default";
+
+		reset-gpios = <&tlmm 191 GPIO_ACTIVE_LOW>;
+
+		vdd-buck-supply = <&vreg_l15b0>;
+		vdd-rxtx-supply = <&vreg_l15b0>;
+		vdd-io-supply = <&vreg_l18b0>;
+		vdd-mic-bias-supply = <&vreg_bob1_e0>;
+
+		#sound-dai-cells = <1>;
+
+		qcom,sdca-compliant;
+		qcom,port-mapping = <2 2 3 4 5 6 7 8>;
+	};
+};
+
 &tlmm {
 	gpio-reserved-ranges = <4 4>, /* EC Secure I3C */
 			       <10 2>, /* OOB UART */
@@ -920,6 +1001,14 @@ wake-n-pins {
 			bias-pull-up;
 		};
 	};
+
+	wcd_default: wcd-reset-n-active-state {
+		pins = "gpio191";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+		output-low;
+	};
 };
 
 &uart14 {
-- 
2.53.0

