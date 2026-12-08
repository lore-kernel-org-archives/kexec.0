Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72543606A31D
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 07:06:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JGzFR69I;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UWXQtHg4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bMbfdY1LkyqBL9VVKzHrUAjOIhMP8OBYVis++bB9lRg=; b=JGzFR69Ik8c4bN/il5Oc07bf+Z
	KElCEVqO2NDr1XTQR38OZ1O8W6GNk7DZCTAg2hOxlkmWhGIau3lVTa+NXBAWoLnCwq/MryZNie08D
	OlxX8Dp9EF4wdjXivIghf0/vodnoy6wLfCTNya5cR8cBcYJm+Peg3TErLA2tOjW+ZuwU9Muz2uQv6
	pwMOtYsQRZ+GmKrKgfwmBoMVxb9EgJRnviK3429jBfA2UBG2sRNvdSm8W07lAoLI5u4NZCtOLpLLV
	clZJOui2iT+2rfOEcs7LhD2mXyly+c8Mv3W5zVMxfagR5G1aNcEpyycpB6yOC4oC1X8cqMZJxXsEh
	Cxh0LCLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapH9-00000008N5h-41IN;
	Tue, 08 Dec 2026 07:06:11 +0000
Received: from out-67.mta1.migadu.com ([2001:41d0:203:375::43] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapGx-00000008N48-1kQi
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 07:06:10 +0000
X-Envelope-To: kexec@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=n4x7CFfHIMjVIy5s7WFs+LAkznrWO2gp3gX4NDiv/v8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796713548; v=1; x=1797318348;
 b=UWXQtHg4I9q18SLcO3i7cnF4WL/X/SZ+6allkw4QnJSCqOqZ6+GXtVLbAhVun1NCbokqdHAk
 tTOA5iy9Jg0qHHjXslA6lKXkH9oZKW6cPfyH638Sc7j9ZPZY4hj0NfIwrZEnAl1bFiTAQdyWZkS
 fl6PqqArzgYAts5EOwfYDlJ4=
X-Envelope-To: kexec@lists.infradead.org
Received: by mta12.migadu.com with ESMTPS id fd44ee9ff32689de;
	Tue, 08 Dec 2026 07:05:48 +0000
X-Mizu-Trace-ID: fd44ee9ff32689de
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 15:05:45 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Srikar Dronamraju <srikar@linux.ibm.com>
Cc: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Dave Young <ruirui.yang@linux.dev>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Madhavan Srinivasan <maddy@linux.ibm.com>, chleroy@kernel.org,
	Sourabh Jain <sourabhjain@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Hari Bathini <hbathini@linux.ibm.com>, linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org
Subject: Re: [PATCH 1/5] crash: Add crash_update_fdt() helper for
 architecture FDT updates
Message-ID: <axesSbdHevp1Qe6p@fedora>
References: <20261208062522.536576-7-srikar@linux.ibm.com>
 <20261208062522.536576-8-srikar@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208062522.536576-8-srikar@linux.ibm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_230559_606571_0DC3E0C9 
X-CRM114-Status: GOOD (  23.68  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/08/26 at 11:55am, Srikar Dronamraju wrote:
> Some architectures (such as powerpc pseries) modify device-tree CPU nodes
> during dynamic partition reconfiguration (DLPAR) rather than on generic
> logical CPU online/offline transitions.
> 
> Introduce crash_update_fdt() and an overridable arch_crash_update_fdt()
> hook so architecture code can update the loaded crash kernel's FDT
> safely under crash_hotplug_lock() and kexec_trylock() without racing
> with kexec_load, kexec_file_load, unload, or panic.

Isn't it that it's added in ppc side, later can be made generic once
other arch has the same handling? I didn't go though the whole patchset
carefully, just a brief checking.

> 
> Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
> ---
>  include/linux/crash_core.h | 29 +++++++++++++++++++++++++++++
>  kernel/crash_core.c        | 37 +++++++++++++++++++++++++++++++++++++
>  2 files changed, 66 insertions(+)
> 
> diff --git a/include/linux/crash_core.h b/include/linux/crash_core.h
> index bc087124cd78..9c79eee0c721 100644
> --- a/include/linux/crash_core.h
> +++ b/include/linux/crash_core.h
> @@ -38,6 +38,19 @@ static inline void arch_kexec_unprotect_crashkres(void) { }
>  static inline void arch_crash_handle_hotplug_event(struct kimage *image, void *arg) { }
>  #endif
>  
> +#ifndef arch_crash_update_fdt
> +/**
> + * arch_crash_update_fdt - Update the loaded crash kernel's FDT segment.
> + * @image: Active crash kimage (kexec_crash_image).
> + * @arg:   Architecture-specific opaque context passed from crash_update_fdt().
> + *
> + * Called under crash_hotplug_lock() and kexec_trylock() with crashkernel
> + * memory temporarily unprotected. Overrides should only update the FDT
> + * segment and must not modify image->hp_action or image->elfcorehdr_updated.
> + */
> +static inline void arch_crash_update_fdt(struct kimage *image, void *arg) { }
> +#endif
> +
>  int crash_check_hotplug_support(void);
>  
>  #ifndef arch_crash_hotplug_support
> @@ -98,6 +111,22 @@ static inline void crash_save_cpu(struct pt_regs *regs, int cpu) {};
>  static inline int kimage_crash_copy_vmcoreinfo(struct kimage *image) { return 0; };
>  #endif /* CONFIG_CRASH_DUMP*/
>  
> +#ifdef CONFIG_CRASH_HOTPLUG
> +/**
> + * crash_update_fdt - Synchronize and invoke arch_crash_update_fdt().
> + * @arg: Architecture-specific opaque context forwarded to
> + *       arch_crash_update_fdt().
> + *
> + * Acquires crash_hotplug_lock() (a mutex, so callers must be in a sleepable
> + * context) and kexec_trylock(), unprotects crashkernel memory, invokes
> + * arch_crash_update_fdt() if a hotplug-capable crash image is loaded, and
> + * re-protects crashkernel memory before releasing the locks.
> + */
> +void crash_update_fdt(void *arg);
> +#else
> +static inline void crash_update_fdt(void *arg) { }
> +#endif
> +
>  #ifdef CONFIG_CRASH_DM_CRYPT
>  int crash_load_dm_crypt_keys(struct kimage *image);
>  ssize_t dm_crypt_keys_read(char *buf, size_t count, u64 *ppos);
> diff --git a/kernel/crash_core.c b/kernel/crash_core.c
> index d0bd2d0cf899..7d12157c1ce6 100644
> --- a/kernel/crash_core.c
> +++ b/kernel/crash_core.c
> @@ -731,6 +731,43 @@ static void crash_handle_hotplug_event(unsigned int hp_action, unsigned int cpu,
>  	crash_hotplug_unlock();
>  }
>  
> +void crash_update_fdt(void *arg)
> +{
> +	struct kimage *image;
> +
> +	crash_hotplug_lock();
> +	/*
> +	 * kexec_load and kexec_file_load serialize on crash_hotplug_lock()
> +	 * before acquiring kexec_lock, so kexec_trylock() only fails if a
> +	 * kexec reboot or crash dump is already in progress.
> +	 */
> +	if (!kexec_trylock()) {
> +		pr_err("kexec_trylock() failed, unable to update crash FDT\n");
> +		goto out;
> +	}
> +
> +	image = kexec_crash_image;
> +	if (!image)
> +		goto unlock;
> +
> +	if (!image->file_mode && !image->hotplug_support)
> +		goto unlock;
> +
> +	/* Needed in order for the segments to be updated */
> +	arch_kexec_unprotect_crashkres();
> +
> +	/* Now invoke arch-specific FDT update handler */
> +	arch_crash_update_fdt(image, arg);
> +
> +	/* Change back to read-only */
> +	arch_kexec_protect_crashkres();
> +
> +unlock:
> +	kexec_unlock();
> +out:
> +	crash_hotplug_unlock();
> +}
> +
>  static int crash_memhp_notifier(struct notifier_block *nb, unsigned long val, void *arg)
>  {
>  	switch (val) {
> -- 
> 2.52.0
> 
> 

