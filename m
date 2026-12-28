Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B9860A3809
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:33:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=g49NwXaM;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oKZhwtuR
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 2CC276020A;
	Wed, 30 Dec 2026 17:33:01 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 2CC276020A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648386;
	bh=2r9wfc8ALo54thpqkUanRtzbLDAIP4meN14tAnoEYxc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=g49NwXaMpoMKEwoW86BOzwTBDtwy1mgAcSVX8ezoX3ufux2iNwwYSeHLMVlLb7ZJU
	 IeN9zF8FqjLfGB7r3loDdbfeoi2ABYb/4hqQBMfqVcQfK8M8ccVDkybdR272QPK1Yo
	 D+/xul1sYBhCsrXakSjAIwwt2qL4b4mlZ7iYD/BQ=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 9F836F806A6; Wed, 30 Dec 2026 17:31:46 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 58359F806AF;
	Wed, 30 Dec 2026 17:31:46 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 4E6EAF80538; Mon, 28 Dec 2026 07:29:51 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798439390;
	b=dGXCTjhhwsOIdvCm4jVrReGX+PtbHsUiG+v8JEsiWPaEp6ASyCi5B4qAj4TalgmTeB5r
	 Dy76AIKdpLHroTehAJr9oTi/0PJPYlaoT705//thib4TRSAUOtU1irJde3+2G+r5hd9GU
	 SUyvhjoE3S23Xk/v3jFacYuhcZwR9qvuzrlU6QLsKhsqmrzcGNXUksnM/r3e/DhP6C8gY
	 3tvkWSBcv+RY1yCaK2/N7V1IOA6809CzImA2RbbOoHsNSE+rfwU9BESJLxbtENuhm/z5U
	 wWmh0ZqzGyDSOtPdYtVTi6rkJ9fihhMJslMw3S1kHpAQDUNzSPZ8bjZ3Tm39NLTo6Qw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798439390;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=2r9wfc8ALo54thpqkUanRtzbLDAIP4meN14tAnoEYxc=;
	b=QBffrWF5G5+Yc9DnrE0lFgbVmkl7yjmHGPZgdivzW8UUDq/5J647gErKyJpugVmlm5Ei
	 GzjOb4yesUot29BGLVWMEp9MmUUFv+2i7he6oJBcETtzOUkjEgvNrclIMZSBx0HDpbX8i
	 ZCQD0XWH8YL/y5fSXn81LfK7htYs/2wzPg/B7nOpL3056rjU8CiJIr4I5oV3kMmQQW44x
	 F9UoAKGrKhTWcl96EdJBjIrknOZiRRrbyW5iJIKjQuJl1cghFCdDQJMrC1T327hdUeEzF
	 v2F68rnEyb+C6i0eXM+4kLBGAqGvfHf98iHc9r7HPdFyunw6jTXe0AXm0rHdYICM9mg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=oKZhwtuR;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 0D1B8F80169
	for <alsa-devel@alsa-project.org>; Mon, 28 Dec 2026 07:29:47 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 0D1B8F80169
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=oKZhwtuR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=zE
	yzZjvPQCRaArSqSzW5fn/f1gRy6eSCcyMc2Fj3cwk=; b=oKZhwtuRq4qb8uQvpJ
	5FMoeGvwRFFYqPEWl4wdXM6qlapSSpmUfZF+q4ePPv5jHFLDRKkDEadrUREABiis
	dqdCGfvDGWttvWSs/Z0qtd315vJlmGk4Oe3iN616tqeyzUiNwVexAoAzPkQ5KRgT
	yAGxPfqcWNwlRCKiMVrgCBrH4=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id
 _____wDnH4PXATJrGCllRw--.46230S2;
	Mon, 28 Dec 2026 14:29:44 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	srini@kernel.org,
	david.rhodes@cirrus.com,
	rf@opensource.cirrus.com,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	i@seaslug.moe,
	j@metarealtyinc.ca,
	gregkh@linuxfoundation.org,
	arpith99@gmail.com,
	hverkuil+cisco@kernel.org,
	sakari.ailus@linux.intel.com,
	linux-arm-msm@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/17] ASoC: qcom: qdsp6: q6afe: fix clk vote response type
 mismatch
Date: Mon, 28 Dec 2026 14:29:40 +0800
Message-ID: <20261228062940.1772-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <03-audio-cover-20261228@163.com>
References: <03-audio-cover-20261228@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDnH4PXATJrGCllRw--.46230S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCrWkGr48WFW3WF1DtFykGrg_yoW5Ar15pa
	yDCan7trWkGFZ5WFWDAF45u3yfuw1xXr13WrWkKa4ayr12qrn8AFWayryq9F4rCr93Gas5
	JF4Iqas8Aw1Dua7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jpxRhUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7Bjd4WsyAdggvQAA3V
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: F7GNM2VJJKGPJHBBZUUYY6746VPBPMOV
X-Message-ID-Hash: F7GNM2VJJKGPJHBBZUUYY6746VPBPMOV
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:31:34 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/F7GNM2VJJKGPJHBBZUUYY6746VPBPMOV/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Val Packett <val@packett.cool>

The response sent by the firmware when requesting a clock vote (opcode
AFE_CMD_RSP_REMOTE_LPASS_CORE_HW_VOTE_REQUEST) does not actually have the
same opcode + status payload as APR_BASIC_RSP_RESULT. Rather, it returns a
single u32 which is the client_handle that must be used in future unvote
requests for the same clock.

As a result of this type confusion, the status returned by the callback to
q6afe_vote_lpass_core_hw was actually an out-of-bounds read. It was only
interpreted as success (0) most of the time due to luck, but there are
reports of random ("more likely on cold boot") errors such as:

[ 20.961100] qcom-q6afe aprsvc:service:4:4: AFE failed to vote (3)
[ 20.961131] Failed to prepare clk 'core': -110

Fix by correctly interpreting the response as a single u32, and actually
store it as the client_handle to ensure unvote would work correctly.

Link: https://lore.kernel.org/all/5976946.DvuYhMxLoT@antlia/
Signed-off-by: Val Packett <val@packett.cool>
---
Backported from upstream (not our work). Upstream author: Val Packett.
Series: [PATCH v2 0/6] ASoC: qcom: fixes and improvements; CVE-2026-142824.
Applied to the TB-9707F Linux 7.3 tree; hunks re-anchored (line offsets differ).
diff --git a/sound/soc/qcom/qdsp6/q6afe.c b/sound/soc/qcom/qdsp6/q6afe.c
index f0ff1350e..9ac51c304 100644
--- a/sound/soc/qcom/qdsp6/q6afe.c
+++ b/sound/soc/qcom/qdsp6/q6afe.c
@@ -393,6 +393,7 @@ struct q6afe {
 	struct q6core_svc_api_info ainfo;
 	struct mutex lock;
 	struct aprv2_ibasic_rsp_result_t result;
+	uint32_t vote_result;
 	wait_queue_head_t wait;
 	struct list_head port_list;
 	spinlock_t port_list_lock;
@@ -1010,13 +1011,14 @@ static int q6afe_callback(struct apr_device *adev, const struct apr_resp_pkt *da
 	const struct aprv2_ibasic_rsp_result_t *res;
 	const struct apr_hdr *hdr = &data->hdr;
 	struct q6afe_port *port;
+	uint32_t *vote_res;
 
 	if (!data->payload_size)
 		return 0;
 
-	res = data->payload;
 	switch (hdr->opcode) {
 	case APR_BASIC_RSP_RESULT: {
+		res = data->payload;
 		if (res->status) {
 			dev_err(afe->dev, "cmd = 0x%x returned error = 0x%x\n",
 				res->opcode, res->status);
@@ -1043,8 +1045,10 @@ static int q6afe_callback(struct apr_device *adev, const struct apr_resp_pkt *da
 	}
 		break;
 	case AFE_CMD_RSP_REMOTE_LPASS_CORE_HW_VOTE_REQUEST:
+		vote_res = data->payload;
 		afe->result.opcode = hdr->opcode;
-		afe->result.status = res->status;
+		afe->result.status = 0;
+		afe->vote_result = *vote_res;
 		wake_up(&afe->wait);
 		break;
 	default:
@@ -1955,6 +1959,8 @@ int q6afe_vote_lpass_core_hw(struct device *dev, uint32_t hw_block_id,
 			       AFE_CMD_RSP_REMOTE_LPASS_CORE_HW_VOTE_REQUEST);
 	if (ret)
 		dev_err(afe->dev, "AFE failed to vote (%d)\n", hw_block_id);
+	else
+		*client_handle = afe->vote_result;
 
 	return ret;
 }

