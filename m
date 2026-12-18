Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D2E606A31D
	for <kexec@archiver.kernel.org>; Fri, 18 Dec 2026 04:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OGIB8cyN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSNHCEld
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KdBZAMWXFtuDqsGPxIcS2UMRmLMbxmrGZp01oa4SQOk=; b=OGIB8cyNcEGDzd
	x4fKWrB18UgT9ibiGGtZ+25mNO9QCf/KHudSnS+8kNqfJfVgZtjoOJhaH+xKutHsJBnS17/4W6xo8
	+EUdBU0VhevsZ6Xc1b5QoeCCZ1rqqp/A50HmWCirz3a7X9oLkTcyhrBjaRHGSFOX5dsFtdPQmdNnS
	u8i75eehjopD//1WYTh4+kU92b20y4nJ/Ac8AzHinGJWk2GtQHwlOY2edsw3CWQgvugbJ6DJEtGX/
	3poWjXQlZqm/I3fgneubKrrOhBPTailsw9iV/XVk1cSFkRXAXq3Bkc9b5Az8vIJeAwjEYKPiMlZpL
	/zZrRf0ebhAfoRr5SNKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQ1E-00000001CEM-0Sk0;
	Fri, 18 Dec 2026 04:56:36 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQ1D-00000001CEE-2OPJ
	for kexec@lists.infradead.org;
	Fri, 18 Dec 2026 04:56:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C31394488F;
	Fri, 18 Dec 2026 04:56:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDBC31F000DC;
	Fri, 18 Dec 2026 04:56:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797569794;
	bh=KdBZAMWXFtuDqsGPxIcS2UMRmLMbxmrGZp01oa4SQOk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KSNHCEld+gsYOAonTP8HYTR//GWUza0wGoNg0Zb+zOg2qGOv9ZIoa/9WQu6120CWY
	 aCDDLGAJR4AdeE7ep7Qg2VwlfbdnQs9ibq5Db9TdXmrseMhEXKTs2LzJLNhNMwjST7
	 8Py2tfu0bFoU6sxpB6JLu4JfXXlb0BBf2KnATfjlBkw2pn+xGkYBZe2kFbW2DeGfdz
	 g9t6ngQwISrt5Lt+Mceltro6Ojiy/kM1vvcs3U+I03kNP0mDTdxODmxq+qdEa/VBLX
	 SGbSGtChxUnJesWEbtiyVvc60vNqgmJHiP+UKebO9xfAC/RYFLjteUjV8YIGtHfUYR
	 ssxYJfGzqx5LQ==
Message-ID: <sashiko-outbox-276742@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/5] crash: Add crash_update_hotplug() helper for
 arch specific image updates
To: "Srikar Dronamraju" <srikar@linux.ibm.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Baoquan
 He" <baoquan.he@linux.dev>, "Mike Rapoport" <rppt@kernel.org>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Dave
 Young" <ruirui.yang@linux.dev>
Cc: "Michael Ellerman" <mpe@ellerman.id.au>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, chleroy@kernel.org, "Anushree
 Mathur" <anushree.mathur@linux.ibm.com>, "Sourabh Jain" <sourabhjain@linux.ibm.com>, "Shivang
 Upadhyay" <shivangu@linux.ibm.com>, "Jinjie Ruan" <ruanjinjie@huawei.com>, "Nicholas
 Piggin" <npiggin@gmail.com>, "Hari Bathini" <hbathini@linux.ibm.com>, kexec@lists.infradead.org
In-Reply-To: <20261218044203.685330-8-srikar@linux.ibm.com>
References: <20261218044203.685330-7-srikar@linux.ibm.com>
 <20261218044203.685330-8-srikar@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 04:56:33 +0000
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crash: unpaired READ_ONCE(kexec_in_progress) races with plain
  store
--

commit 284278881474e9aa61d594f798edba7a0f2e1fe8
Author: Srikar Dronamraju <srikar@linux.ibm.com>

crash: Add crash_update_hotplug() helper for arch specific image updates

This commit adds crash_update_hotplug() to allow architecture-specific
callbacks to update the loaded crash kernel image under
crash_hotplug_lock() and kexec_trylock().

> diff --git a/kernel/crash_core.c b/kernel/crash_core.c
> index d0bd2d0cf8990..a1117676dfe2c 100644
> --- a/kernel/crash_core.c
> +++ b/kernel/crash_core.c
> @@ -731,6 +731,54 @@ static void crash_handle_hotplug_event(unsigned int =
hp_action, unsigned int cpu,

[ ... ]

> +void crash_update_hotplug(void (*fn)(struct kimage *image, void *arg), v=
oid *arg)
> +{
> +	struct kimage *image;
> +	int retries =3D 100;
> +
> +	for (;;) {
> +		crash_hotplug_lock();
> +		if (kexec_trylock())
> +			break;
> +		crash_hotplug_unlock();
> +
> +		if (READ_ONCE(kexec_in_progress) || !--retries) {
> +			if (!READ_ONCE(kexec_in_progress))
> +				pr_info("kexec_trylock() failed, unable to update crash image\n");
> +			return;
> +		}
> +		fsleep(1000);
> +	}

[Severity: Low]
Does this READ_ONCE(kexec_in_progress) need a matching WRITE_ONCE() in
kernel_kexec()?

In kernel/kexec_core.c, kernel_kexec() sets kexec_in_progress =3D true with=
 a
plain store while holding __kexec_lock.  Because crash_update_hotplug() pol=
ls
READ_ONCE(kexec_in_progress) without holding __kexec_lock, a concurrent kex=
ec
reboot and hotplug update creates a data race flagged under
CONFIG_KCSAN_STRICT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218044203.6853=
30-7-srikar@linux.ibm.com?part=3D1

