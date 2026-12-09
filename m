Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E52606A323
	for <alsa-devel@archiver.kernel.org>; Wed,  9 Dec 2026 21:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=Tj4Ixkut
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 7D4C760288;
	Wed,  9 Dec 2026 22:04:42 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 7D4C760288
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796850287;
	bh=vJfaf/ncnjZWXZnuhfE+/RI4qua/nq/Z4gHUSW7QwGU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=Tj4IxkutpGSrHvAQ1aiDKl/ubdA39+dKLeONjTURDGid3GflsZq2RFXIopttgV8c/
	 Hsnl90KTUFizIrsmTeqbmgLb+9c5XIIY1WftXGN2lDCQmSLguhHaETGNbxFRP1I1Ct
	 GwRf/376AwD5JnSAM591ktXUAlTf/ePqyAKz44xE=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 31CFAF8963B; Wed,  9 Dec 2026 22:02:02 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id DB981F89616;
	Wed,  9 Dec 2026 22:02:01 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 4B641F805EC; Wed,  9 Dec 2026 18:29:23 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796837360;
	b=eqqPR+R90bADMkhlUb5c0GNEQcHDjlgSfkYUWoaOjdBWnYoS36atkBPRa48MXQjsgLKR
	 CIT65667Yq+hQHFqYSl+Y28f7CMhdtGEr3MxJljsr8caYreFbNy+Zi4REDWAv2EgEwPR6
	 RarLt3Ov5EQ/ruslLn8n1aDCCEtd8hXY7bwpWkVXVBKUv9HIMGQzejyyMQ0Cj9jNSMC5U
	 5NNVFF0AEPz6kTDWZcHtgwkXMn5+FMd1BC8BCTWcfbq++/EnZDPnIOY7JHd4eg1+IS6Yl
	 FgWlOarc8SCb2Q3tjW2FsKQIwI6rLYyvYv2GqQ9DnTEBzBGUsU3heJ8dqJwIJrjo5cA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796837360;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=vJfaf/ncnjZWXZnuhfE+/RI4qua/nq/Z4gHUSW7QwGU=;
	b=driWlDQR4bCySaf1mSFdUS46RX9XHEp8oji1mYHBdCSrbSQRNtQnfdHJKzd+6p/a+ggj
	 z58uXBeIiEUFGD1P21LgYy206Sm+TTEdReuO3JhxGNJY4KnupVGFQK6+Won1/FoVLdfPW
	 91huKJTQJiZgcS0HAdovs9hFF/PdJYsAMNhK8k+o4d+9Xu1fOwLIdEdXaSv6TSfeeJQYf
	 CB2bbo7O11NSIff/E8/AX+lJvrNb0f/8HPwkBsMmbawN05T7eO+mTOMELbLXaHdP+Z9Pi
	 9PMXGTVZIblmK3p8Ilb6KJx95v1VIpqqVDKin/eNjRbT0nn1sWjbTeVf+VGqU9YJlRA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com
 [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 3C4A0F805C7
	for <alsa-devel@alsa-project.org>; Wed,  9 Dec 2026 18:29:18 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 3C4A0F805C7
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso832420f8f.2
        for <alsa-devel@alsa-project.org>;
 Wed, 09 Dec 2026 09:29:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837358; x=1797442158;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P8n/jt/QFhNp2h4OEuKw69a4Py8+DuPNP0dLUc5aOoY=;
        b=OAqxSEiJmOOdCdYJ1ctrvRiQVXiEvHN5EO7Tuy/JTbTYgsM84giNuqQu0hERb9n4ps
         4imGJWHZYBRL/FWYOfBg1fYgQT7bw77FuPWZmQqWu1yLwAeJdgPXb1/HfSVlywWwzOuv
         B8xLLl1pCgV0+IEqZEQA3cg5z6jW/zCTRoAMn2v2CC+8zcY0h/0IkJvicXVN9QaI9Shi
         gOJXbeT3KV9drka3oxmCqlzdYly8648rCTvNsTU0JB7krPf+a2XokyEfdOceZhDA3IGF
         SmIfql/AnhASqQurL0gH0JLLCH4tgwTIf8ziRnHfATes67r0RZscJ+iyAYcpPAj4kykw
         hCsw==
X-Forwarded-Encrypted: i=1;
 AL+hErHQaNfZHxYnJGBq+R41+BibhmeurIRoik0ul6w5Dk7yV5eHN57FkHIiVm69wfpfWnoXILegoI3Tkg/9@alsa-project.org
X-Gm-Message-State: AB4q+uEkruvM+S6KACIk6qIpjyfTFme71LVTjiBL5Tu0xayn4nxIjPqe
	d+qKR8jRaSzlEHF8olU/mILGUPNQmbAyFohaQSZQYolf3NKaGeGk4OVj
X-Gm-Gg: AZFdTZfbxJiwnP2YfVofdaZ1u0gdcnr0Ipshk9LPp2VWrjw0pXQTTgAYC3H7wrkwRUL
	uaVpW5iGegL9Se3fku3Z3kqsjyK7JOKzAw5tPKNESyckiKbGPSNsUi8TDLWdXePg9xL4WGy03Fw
	2LcihQGB0sH5Lr5HVSLyzyGa2a1H+onbORlkSoMBLAQNcibl5Mh7o0Q36qug5ut3qd5t1X5Iz1f
	MBYX+irVwNICFTKiVfnoM0z/nIcM7FW42/rvDbEiUnFOPrzB0F/JJGTpz8Hbv2vrmdQkjtvUtrO
	foeVHLz4Eo9E3hyI7a45+O5vJ1t+qX4fftiie/clHRIGfjYkvmULEt3w9C++ECrK51nTTL9eqNT
	2lD0VvZf/orNdyM/5z5zS5IfeRXO7ai2/Yto7cbYbTJLKRTo/XJmVZNdh1yoFcgi2Gz4udRiWX2
	1yrffu06L02d8EAh1q1keQyLNlUDDdEL+zLRki3IyaZoRiKkmPWe9qHDOshvWb57DtpAWdX9gAk
	H2KzT098Hk5lnkkgYkVKN3vtArhrTpdpSqR6A5IW75n6aUHVeUbnYTgAnSiqC6gTuuT0EG4kWDJ
	dZIMcgMaKyfYiYsQfEO+RoOaXkOowcgpELSO6r4i9u7vkeMT+ohGHD9bvJ+IC/f84ylph9dybvq
	56g+9wucpKYHoQeRXL3Gi5jxKje+/0A/ad9rUwGBRFA/jl9ZcM8mm
X-Received: by 2002:a05:6000:4b1e:b0:4a6:bc53:246b with SMTP id
 ffacd0b85a97d-4e04c02125emr6655752f8f.30.1796837358308;
        Wed, 09 Dec 2026 09:29:18 -0800 (PST)
Received: from cachyos (2a01cb0c82caf900a186612f304bfea5.ipv6.abo.wanadoo.fr.
 [2a01:cb0c:82ca:f900:a186:612f:304b:fea5])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e02a6188edsm7545440f8f.59.2026.12.09.09.29.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:29:17 -0800 (PST)
From: =?UTF-8?q?Isma=C3=AFl=20Bahloul?= <ismail@ismailbahloul.com>
To: linux-sound@vger.kernel.org
Cc: tiwai@suse.com,
	perex@perex.cz,
	linux-usb@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	=?UTF-8?q?Isma=C3=AFl=20Bahloul?= <ismail@ismailbahloul.com>,
	David Fredman <davfre@gmail.com>
Subject: [PATCH v9 5/8] ALSA: usb: babyfacepro: add S3 suspend/resume
Date: Wed,  9 Dec 2026 18:28:58 +0100
Message-ID: <20261209172901.61994-6-ismail@ismailbahloul.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209172901.61994-1-ismail@ismailbahloul.com>
References: <20261209172901.61994-1-ismail@ismailbahloul.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-MailFrom: i.bahloul01@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: DL7GXAUF5GEG6A4UFOASYPPPFLRGVSU4
X-Message-ID-Hash: DL7GXAUF5GEG6A4UFOASYPPPFLRGVSU4
X-Mailman-Approved-At: Wed, 09 Dec 2026 20:58:57 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/DL7GXAUF5GEG6A4UFOASYPPPFLRGVSU4/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

The device loses its registers across a system suspend.  On suspend,
move the card to D3hot, let the PCM core suspend the substreams
(applications get -ESTRPIPE and restart), then kill the session's URBs
before cancelling the stream work their handlers queue.  On resume,
re-run the cold init, replay the cached mixer state and flags, and
move the card back to D0, also when the resume fails, so that control
and PCM calls return an error instead of waiting.  A resume that
follows a device reset goes through reset_resume instead of a re-probe,
so the cached state is replayed in place.

Autosuspend stays off: the driver does not set supports_autosuspend,
so the USB core keeps the device awake while the interface is bound.

Co-developed-by: David Fredman <davfre@gmail.com>
Signed-off-by: David Fredman <davfre@gmail.com>
Signed-off-by: Ismaïl Bahloul <ismail@ismailbahloul.com>
---
 sound/usb/babyfacepro/babyfacepro.c | 96 ++++++++++++++++++++++++++---
 sound/usb/babyfacepro/babyfacepro.h |  4 +-
 2 files changed, 89 insertions(+), 11 deletions(-)

diff --git a/sound/usb/babyfacepro/babyfacepro.c b/sound/usb/babyfacepro/babyfacepro.c
index a7c33ebb4..ccc8b6d53 100644
--- a/sound/usb/babyfacepro/babyfacepro.c
+++ b/sound/usb/babyfacepro/babyfacepro.c
@@ -3,7 +3,8 @@
  * RME Babyface Pro / Pro FS - proprietary-mode USB audio driver
  *
  * Core driver: USB vendor requests + cold init, interrupt-URB PCM
- * streaming, and the card lifecycle (probe/disconnect/module entry).
+ * streaming, the mixer-state replay after a resume, and
+ * the card lifecycle (probe/disconnect/PM/module entry).
  *
  * See babyfacepro.h for the shared device state and register map,
  * and babyfacepro-ctl.c for the ALSA control surface.
@@ -198,9 +199,9 @@ int bf_pitch_write(struct snd_usb_babyface *chip, int pitch)
 }
 
 /* The cold-start init (cap_coldplug.pcap), verbatim from the user-space
- * reference (protocol::streaming_init).  Run at probe, where the
- * device state is unknown; a session start does not need it (see
- * babyface_stream_start()).
+ * reference (protocol::streaming_init).  Run at probe and after resume,
+ * where the device state is unknown; a session start does not need it
+ * (see babyface_stream_start()).
  */
 int bf_cold_init(struct snd_usb_babyface *chip)
 {
@@ -267,8 +268,17 @@ int bf_cold_init(struct snd_usb_babyface *chip)
 	return 0;
 }
 
-/* Re-apply the whole cached mixer state to the device, whose registers
- * the cold init cleared.  Caller holds chip->mutex.
+/* Units probed since the module was loaded.
+ * The SELECT selection is not in the readback, and the values alsactl
+ * restores right after a probe are the ones of the last alsactl store.
+ * After a boot that is the last shutdown, the newest there is.  A later
+ * probe of the same unit (a usbfs claim released, an unbind, a replug)
+ * may follow SELECT presses made since, so bf_panel_select_put() needs
+ * to tell the two apart.
+ */
+/* Re-apply the whole cached mixer state after a resume (the device
+ * lost its registers across a system suspend - TotalMix does the same
+ * re-apply).  Caller holds chip->mutex.
  */
 int babyface_restore_state(struct snd_usb_babyface *chip)
 {
@@ -729,8 +739,9 @@ static int babyface_stream_start(struct snd_usb_babyface *chip)
 	/* A session start is what the RME Windows driver sends
 	 * (cap_audio): the trigger pair, the URBs, the arm.  The device
 	 * keeps its mixer state between sessions, so nothing is cleared
-	 * or re-applied here; the cold init runs at probe only.  The rate
-	 * is written first: hw_params only re-points the speed multiplier.
+	 * or re-applied here; the cold init runs at probe and resume
+	 * only.  The rate is written first: hw_params only re-points the
+	 * speed multiplier.
 	 */
 	ret = bf_clock_write(chip);
 	if (ret < 0)
@@ -1597,7 +1608,8 @@ static int babyface_probe(struct usb_interface *intf,
 	card->private_free = babyface_private_free;
 
 	chip->dev = usb_get_dev(dev);
-	/* USB autosuspend is untested: nothing in this driver holds a PM
+	/* USB autosuspend is untested: babyface_suspend()/_resume() don't
+	 * check PMSG_IS_AUTO, and nothing in this driver holds a PM
 	 * reference while streaming, so an autosuspend request could race
 	 * a live stream.  Disable it explicitly rather than ship an
 	 * untested code path - full autosuspend support (correct
@@ -1865,6 +1877,69 @@ static void babyface_disconnect(struct usb_interface *intf)
 	snd_card_free_when_closed(chip->card);
 }
 
+static int babyface_suspend(struct usb_interface *intf, pm_message_t message)
+{
+	struct snd_usb_babyface *chip = usb_get_intfdata(intf);
+
+	if (!chip)
+		return 0;
+	snd_power_change_state(chip->card, SNDRV_CTL_POWER_D3hot);
+	snd_pcm_suspend_all(chip->pcm);
+	/* The URB handlers queue the work: kill them first. */
+	scoped_guard(mutex, &chip->mutex) {
+		if (chip->streaming)
+			babyface_stream_kill(chip);
+	}
+	cancel_work_sync(&chip->stream_work);
+	return 0;
+}
+
+/* The register state of a resumed device.  Caller holds chip->mutex. */
+static int bf_resume_locked(struct snd_usb_babyface *chip)
+{
+	int err;
+
+	err = usb_set_interface(chip->dev, BF_IFACE, chip->alt);
+	if (err < 0)
+		return err;
+	err = bf_cold_init(chip);
+	if (err < 0)
+		return err;
+	err = babyface_restore_state(chip);
+	if (err < 0)
+		return err;
+	return bf_state_apply_flags(chip);
+}
+
+static int babyface_resume(struct usb_interface *intf)
+{
+	struct snd_usb_babyface *chip = usb_get_intfdata(intf);
+	int err;
+
+	if (!chip)
+		return 0;
+
+	/* The device lost its state across the suspend; re-run the cold
+	 * init and re-apply the cached mixer state.  Suspended PCM
+	 * substreams are woken by the core - apps get -ESTRPIPE and
+	 * restart (prepare starts a new session).
+	 *
+	 * This is also the reset_resume handler.  Some hosts reset the
+	 * device on resume; that needs nothing more than the cold init
+	 * already does here, and without the handler the USB core unbinds
+	 * and re-probes the driver instead: the card goes away, open PCMs
+	 * fail, and udev's alsactl restore then loads the mixer state
+	 * stored at the last shutdown over the current one.
+	 */
+	scoped_guard(mutex, &chip->mutex)
+		err = bf_resume_locked(chip);
+	/* Back to D0 even on an error, so a control or PCM call fails
+	 * instead of sleeping until the next resume.
+	 */
+	snd_power_change_state(chip->card, SNDRV_CTL_POWER_D0);
+	return err;
+}
+
 static const struct usb_device_id babyface_ids[] = {
 	{ USB_DEVICE(USB_VENDOR_RME, USB_PRODUCT_BABYFACE_PRO_FS) },
 	{ }
@@ -1875,6 +1950,9 @@ static struct usb_driver babyface_driver = {
 	.name = "snd-usb-babyface-pro",
 	.probe = babyface_probe,
 	.disconnect = babyface_disconnect,
+	.suspend = babyface_suspend,
+	.resume = babyface_resume,
+	.reset_resume = babyface_resume,
 	.id_table = babyface_ids,
 };
 
diff --git a/sound/usb/babyfacepro/babyfacepro.h b/sound/usb/babyfacepro/babyfacepro.h
index 18bc7f005..bd26ff8a8 100644
--- a/sound/usb/babyfacepro/babyfacepro.h
+++ b/sound/usb/babyfacepro/babyfacepro.h
@@ -12,7 +12,7 @@
  * snd-usb-audio quirk.
  *
  * babyfacepro.c holds the card lifecycle, the PCM stream and the
- * mixer-state persistence across re-probes;
+ * mixer-state persistence across re-probes and resume;
  * babyfacepro-ctl.c holds the ALSA control surface - the hardware
  * mixer.
  *
@@ -401,7 +401,7 @@ void babyface_pcm_stop_both(struct snd_usb_babyface *chip, snd_pcm_state_t state
 void babyface_stream_work(struct work_struct *work);
 extern const struct snd_pcm_hw_constraint_list bf_rates_constraint;
 
-/* Mixer-state persistence across interface re-probes. */
+/* Mixer-state persistence across interface re-probes/resume. */
 int babyface_restore_state(struct snd_usb_babyface *chip);
 int bf_state_apply_flags(struct snd_usb_babyface *chip);
 
-- 
2.56.1

