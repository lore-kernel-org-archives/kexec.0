Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C13C606A31D
	for <kexec@archiver.kernel.org>; Wed, 16 Dec 2026 01:04:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QFReNmeG;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aGpnsf59
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CycBGfYM6Lhy7Xm8NvHX3P3+vfNsXc9WQhmBEmF5NQ8=; b=QFReNmeGz2+gQRT0rKtwiN9/Vr
	cG86EIFvjeGQN4HZRSUtimbXdJLpcHAQXDvqABkLiLhQgaTFS+h9ORuCD8zhxff+WN1b8EpiTCQiB
	viPUalQlWqnzzSgEq/2V2cXru2oL54cpqpmSyoFLAGiPaDNm8soCedKzua7fwwGT8IqKYOl+n3r8k
	axtgbrv2hl6PjLilQs130jAmK97JYDyh33kov0yO5CHu86jxsQLyZO7BFA3D7a3ksEpLiHXOryv0C
	m/3KugAKIy6WZbUgc3ZGA2GhWZ8iMuz6MqoAvxS7/w4p6YPVw9v10HN86AY6Q/ImFOsi+mie32PcC
	tp8jPREg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddRK-0000000C0G7-0N1Q;
	Wed, 16 Dec 2026 01:04:18 +0000
Received: from mail-oo1-xc48.google.com ([2607:f8b0:4864:20::c48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddRH-0000000C0Fi-3s6Q
	for kexec@lists.infradead.org;
	Wed, 16 Dec 2026 01:04:17 +0000
Received: by mail-oo1-xc48.google.com with SMTP id 006d021491bc7-71b793871dcso2358128eaf.2
        for <kexec@lists.infradead.org>; Tue, 15 Dec 2026 17:04:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797383054; x=1797987854; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CycBGfYM6Lhy7Xm8NvHX3P3+vfNsXc9WQhmBEmF5NQ8=;
        b=aGpnsf593lE6Kv/6xJHNdc+XSnTBxrqSaUU8bm8zi/INK0J5n6v3kBbSU/1rk57QD3
         tlM3XEc32blptwF8VC2+IgMx4Kc4Ah2uLiauFaTpuVQqfLKQVqkHqOTKEE6s3cMA90eg
         tSuPz/RHDKY5bIu7nzTbchlGwOJ5S1HaoLBxmj0JNetCaAJ5kfdCT9JtnjFbc2gXBzN2
         xnYEOSbjj+4PSMfF/FCcRzdnfy6QmvNdx5MSYgf0TPm6/OJnfN6/Ik5KItQyHC19QoAr
         V4dDZIXUaWbu9Yvns0j/pfQSdVZK8Xz0XUylXSBw1a2pgRtuKSeSev2m7Q1Iizgi2G7e
         /KzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383054; x=1797987854;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CycBGfYM6Lhy7Xm8NvHX3P3+vfNsXc9WQhmBEmF5NQ8=;
        b=EZSEscETHP+fxoVugqxMwmYQ7xa5JpYZO3Uk4PYTF06cYOKLPBznr5/4W9ad4N9UTn
         22GVaDj7LmO5eE+qFltic5MJrV0B+YvPCPYnGOwwiQSABT/i3LrOLxTcDYtXqt4gdQA+
         h9EUYFHoMxPQ3LCIdz5VwUTlsjxz74NcIIXT9yszdvKqkkykkFUp8cW/zWJKIIQLTXm+
         uwxvlNytV5kuTjB0MnKeQ9x/hF9qKdUHqCMrX0SATLaZL4i6spGfnc+dzqZCprpFlx3t
         Mq6FQ7+0GAybdsrXRDwsx1LEUKYv7DXEQcgPZYxBOu2eKVzqDjwHmPRuKjtJVyjSvMYo
         Hjqg==
X-Forwarded-Encrypted: i=1; AL+hErE/qbpOCa3zdB/EOmx+Vhy5uN0FxFmxD39qGUTfgrmVMabt7k0kuX4lcHfvInTEOdRHZ105kw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHAEaFDmVQpmueMqQlZugjQwbT6lMW9axqrWIiOmYSw3Qfm4q+x
	y8sYDQgmNm/JI6VciQo1BzvEjDdJH0GFcYHFWEObzmzWKaS8u/cYBy/mdhvgI06FcOlGu9gvKUk
	MZtKk3YvVf9UwSw==
X-Received: from iohd2-n1.prod.google.com ([2002:a05:6602:86c2:10b0:9c7:7732:c3c1])
 (user=skhawaja job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:99b:b0:71b:436b:6f91 with SMTP id 006d021491bc7-71ff0432ae4mr558677eaf.40.1797383053896;
 Tue, 15 Dec 2026 17:04:13 -0800 (PST)
Date: Wed, 16 Dec 2026 01:04:11 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216010411.1220204-1-skhawaja@google.com>
Subject: [PATCH] liveupdate: Serialize the number of files using an FLB
From: Samiullah Khawaja <skhawaja@google.com>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Pratyush Yadav <pratyush@kernel.org>
Cc: David Matlack <dmatlack@google.com>, kexec@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Samiullah Khawaja <skhawaja@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_170416_002028_F0AFD638 
X-CRM114-Status: GOOD (  20.08  )
X-Spam-Score: -9.5 (---------)
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-28.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The outgoing FLB refcount tracks both the number of preserved files that
depend on the FLB and the references taken with
liveupdate_flb_get_outgoing(). luo_flb_serialize() writes this refcount
as the file count for the next kernel, where it is dropped once per
finished file.

If a caller holds a liveupdate_flb_get_outgoing() reference when the FLBs
are serialized, the serialized count is higher than the number of files.
In the next kernel the count doesn't drop to zero after the last file is
finished, so the FLB finish callback never runs and the incoming FLB
object, its KHO memory and its module reference are leaked.

Track the FLB refcount and the number of preserved files separately. Only
the number of preserved files is passed to the next kernel. The refcount
is specific to the current kernel and is not serialized.

Fixes: 36882f339239 ("liveupdate: Reference count outgoing FLB data")
Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
---
 include/linux/liveupdate.h  |  7 ++++++-
 kernel/liveupdate/luo_flb.c | 26 ++++++++++++++++++--------
 2 files changed, 24 insertions(+), 9 deletions(-)

diff --git a/include/linux/liveupdate.h b/include/linux/liveupdate.h
index f01e9ab68d99..b26b0a7a0d51 100644
--- a/include/linux/liveupdate.h
+++ b/include/linux/liveupdate.h
@@ -169,9 +169,13 @@ struct liveupdate_flb_ops {
 
 /*
  * struct luo_flb_private_state - Private FLB state structures.
- * @count:     The number of preserved files currently depending on this FLB.
+ * @count:     The number of preserved files currently depending on this FLB,
+ *             plus the references taken with liveupdate_flb_get_incoming() or
+ *             liveupdate_flb_get_outgoing().
  *             This is used to trigger the preserve/unpreserve/finish ops on the
  *             first/last file.
+ * @files:     The number of preserved files depending on this FLB. This is the
+ *             count passed to the next kernel.
  * @data:      The opaque u64 handle returned by .preserve() or passed to
  *             .retrieve().
  * @obj:       The live kernel object returned by .preserve() or .retrieve().
@@ -184,6 +188,7 @@ struct liveupdate_flb_ops {
  */
 struct luo_flb_private_state {
 	refcount_t count;
+	atomic_long_t files;
 	u64 data;
 	void *obj;
 	struct mutex lock;
diff --git a/kernel/liveupdate/luo_flb.c b/kernel/liveupdate/luo_flb.c
index cd715a7c1d99..4c497493aba7 100644
--- a/kernel/liveupdate/luo_flb.c
+++ b/kernel/liveupdate/luo_flb.c
@@ -128,6 +128,7 @@ static int luo_flb_file_preserve_one(struct liveupdate_flb *flb)
 		} else {
 			refcount_inc(&private->outgoing.count);
 		}
+		atomic_long_inc(&private->outgoing.files);
 	}
 
 	return 0;
@@ -155,6 +156,14 @@ void liveupdate_flb_put_outgoing(struct liveupdate_flb *flb)
 	}
 }
 
+static void luo_flb_file_unpreserve_one(struct liveupdate_flb *flb)
+{
+	struct luo_flb_private *private = luo_flb_get_private(flb);
+
+	atomic_long_dec(&private->outgoing.files);
+	liveupdate_flb_put_outgoing(flb);
+}
+
 static int luo_flb_retrieve_one(struct liveupdate_flb *flb)
 {
 	struct luo_flb_private *private = luo_flb_get_private(flb);
@@ -268,7 +277,7 @@ int luo_flb_file_preserve(struct liveupdate_file_handler *fh)
 
 exit_err:
 	list_for_each_entry_continue_reverse(iter, flb_list, list)
-		liveupdate_flb_put_outgoing(iter->flb);
+		luo_flb_file_unpreserve_one(iter->flb);
 	up_read(&luo_register_rwlock);
 
 	return err;
@@ -293,7 +302,7 @@ void luo_flb_file_unpreserve(struct liveupdate_file_handler *fh)
 
 	guard(rwsem_read)(&luo_register_rwlock);
 	list_for_each_entry_reverse(iter, flb_list, list)
-		liveupdate_flb_put_outgoing(iter->flb);
+		luo_flb_file_unpreserve_one(iter->flb);
 }
 
 /**
@@ -593,12 +602,13 @@ void __init luo_flb_setup_incoming(u64 flbs_pa)
  *
  * This function is called from the reboot path. It iterates through all
  * registered File-Lifecycle-Bound (FLB) objects. For each FLB that has been
- * preserved (i.e., its reference count is greater than zero), it writes its
+ * preserved (i.e., at least one preserved file depends on it), it writes its
  * metadata into the memory region designated for Kexec Handover.
  *
  * The serialized data includes the FLB's compatibility string, its opaque
- * data handle, and the final reference count. This allows the new kernel to
- * find the appropriate handler and reconstruct the FLB's state.
+ * data handle, and the number of preserved files depending on it. This allows
+ * the new kernel to find the appropriate handler and reconstruct the FLB's
+ * state.
  *
  * Context: Called from liveupdate_reboot() just before kho_finalize().
  */
@@ -611,13 +621,13 @@ void luo_flb_serialize(void)
 	guard(rwsem_read)(&luo_register_rwlock);
 	list_private_for_each_entry(gflb, &luo_flb_global.list, private.list) {
 		struct luo_flb_private *private = luo_flb_get_private(gflb);
-		long count = refcount_read(&private->outgoing.count);
+		long files = atomic_long_read(&private->outgoing.files);
 
-		if (count > 0) {
+		if (files > 0) {
 			strscpy(fh->ser[i].name, gflb->compatible,
 				sizeof(fh->ser[i].name));
 			fh->ser[i].data = private->outgoing.data;
-			fh->ser[i].count = count;
+			fh->ser[i].count = files;
 			i++;
 		}
 	}
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


