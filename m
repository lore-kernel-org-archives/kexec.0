Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02964606A32D
	for <kexec@archiver.kernel.org>; Fri, 18 Dec 2026 20:14:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UTKohsg4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAzcHkg7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AuxoW8Q6KEKjQpLsEQNaVouW4PQmPxhTtsxZaQcZNpU=; b=UTKohsg4+ESvYpW9ApUC6S1I7r
	Y0qTGLhHwJj5HrcSDJixT2IRqL+alzIYeFNPlhAVhAOoOKqqXbtzW7biMerXCj1PYUerJrhL9DocQ
	oiwAeaf1tDFDeQ3TgJYAjSieOj//mmNzMMACPSYuTWQUPbcsxqC2nwhUdW7McZZF6xQqIgvWlpBv/
	hP8BpumR2w8sIZtnOvjSNvc1y5+/1Z3sCdhapWlEGktOkp9mPUxIcpUFu/pTcO8yueCDgQpbaIgw+
	B60e+6+guddyu0/ySz7a6fK6q3mXywaGi6kqUUE1XXrjhkx9b3xOp1+AkzzreLWa0CsIyGxuW6bUe
	pjy7J8Ww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeeLq-00000003bUe-3JwM;
	Fri, 18 Dec 2026 20:14:50 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeeLm-00000003bUG-2lGW;
	Fri, 18 Dec 2026 20:14:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BE1AF447D6;
	Fri, 18 Dec 2026 20:14:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F58D1F000D9;
	Fri, 18 Dec 2026 20:14:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624885;
	bh=AuxoW8Q6KEKjQpLsEQNaVouW4PQmPxhTtsxZaQcZNpU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SAzcHkg7TMAmACEdxDUzhXmSdvp4QR1iIKy/9iGE9DEAG+GRN7GwPBxCUy6mnXu3t
	 b0LW19oIe3xfmiYputRQwmvSqHm+1bwL7elUF8yQ/IkvG73jaVXFfgLNXauzJIWN52
	 GkriGjSLDDmIwwG9tM+Y7p7VebYK3XO1RdWiyOCsMpwPdxHHI38lsfiL6aRHqEJLsm
	 c/OheRB0OXKeYHQYcK5gnNwFVqgbp7uNWgGj+0E+3MTqHDQzRifNYiBj9SLwqrqzVn
	 tQJSkPpJdyzdJDTbKmYDx7yAdLUG5JbXy5lyzi0wqkjBtbClTgwcct4FTIMSLScSJq
	 Rk/rJEW/3fu3A==
Date: Fri, 18 Dec 2026 12:14:45 -0800
From: Kees Cook <kees@kernel.org>
To: Coiby Xu <coiby.xu@gmail.com>
Cc: kexec@lists.infradead.org, Andrew Morton <akpm@linux-foundation.org>,
	Sourabh Jain <sourabhjain@linux.ibm.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Dave Young <ruirui.yang@linux.dev>,
	Pratyush Yadav <pratyush@kernel.org>, Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Jinjie Ruan <ruanjinjie@huawei.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 7/9] crash_dump: Check the function return codes in
 restore_dm_crypt_keys_to_thread_keyring
Message-ID: <1797519300.0839daca024acf68@kernel.org>
References: <20260909003657.1570544-1-coiby.xu@gmail.com>
 <20260909003657.1570544-8-coiby.xu@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260909003657.1570544-8-coiby.xu@gmail.com>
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Sep 09, 2026 at 08:36:49AM +0800, Coiby Xu wrote:
>  	for (int i = 0; i < keys_header->total_keys; i++) {
>  		key = &keys_header->keys[i];
>  		pr_debug("Get key (size=%u)\n", key->key_size);
> -		add_key_to_keyring(key, keyring_ref);
> +		ret = add_key_to_keyring(key, keyring_ref);
> +		if (ret)
> +			break;
>  	}

What Sashiko wrote about key_size here is right: if the saved size is
damaged, user_preparse() reads past the end of the buffer. Under QEMU,
with a size of 30000:

  BUG: KASAN: slab-out-of-bounds in user_preparse+0x120/0x1a0
  Read of size 30000

It's the same for a key_desc without a NUL, in strlen(). Could v6 skip
such keys? With this in front of the pr_debug(), KASAN reports nothing
any more, and the other keys are still restored:

		if (key->key_size > KEY_SIZE_MAX ||
		    !memchr(key->key_desc, '\0', KEY_DESC_MAX_LEN)) {
			pr_err("Skipping corrupt dm-crypt key %d\n", i);
			continue;
		}

(Found and tested with an LLM's help.)

-Kees

-- 
Kees Cook

