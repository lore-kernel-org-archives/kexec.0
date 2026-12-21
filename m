Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA86C606A33A
	for <kexec@archiver.kernel.org>; Mon, 21 Dec 2026 15:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o5dlFZcD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LK4YmLhy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tuDeFuBDDzCMq/I83kuaKWg/CCu5EEQFnBiWBeKmP4A=; b=o5dlFZcDAjzptE
	W9Sjgpi5WYPCQC/6msJcCHwoDqlypE8K0cZtib1LgmsDk3wrfYkG2Gp860yWYr8WhKjRE75Y/O5Pw
	FctpLz66Dfkw0RhNbnODVwRtm/dECAsgBv3gPC+FryFxTI7ucqRc3628XTXBufh5fYHSWY1Tdyme1
	8xkxY07clHgyKwNerHONbtrqqmM2n4A8O7W9TrULsbf2LUWYcvaFZgiyRbYCjEq6dviXu1qOCofQ1
	rQkZKdzXlmS2j1IXK35LyiQLucu0vLUpdXP+PJI/GoP03TT2o32+TwlIbnut0v5SAB2zHDpkMHF35
	iFslP2ZFV2yxS618Y2Zg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xffYg-00000008NxP-1bVV;
	Mon, 21 Dec 2026 15:44:18 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xffYf-00000008NxH-102w
	for kexec@lists.infradead.org;
	Mon, 21 Dec 2026 15:44:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 549A260D14;
	Mon, 21 Dec 2026 15:44:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 111631F000D9;
	Mon, 21 Dec 2026 15:44:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797867856;
	bh=tuDeFuBDDzCMq/I83kuaKWg/CCu5EEQFnBiWBeKmP4A=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=LK4YmLhydw0KcuBiCeJNkTfEQTCnmyC64yU3C0eTc39fXG/LA/INB4QcihOhH0Ol2
	 1JR3Z31OGpAJ8yqjt1GZbkwKNWsqjhO6Mv7bzHPWW7GZZ8vs7xpmsROWuntu3oF25W
	 D9vkbdc0ODkaRFc78UIHHOu3iADBaPTKX7o0xCTx4oGHUTWHns3whdx8D1ctbfCER8
	 7WTMQFZrdWpnuCV3ilQNccHd1E3QgnzyMdiiG/qgiVQrHT6h3JlMVwQz41aigSuf8X
	 5UH/9BS/KbvPHFp8BKAzgVxCblcsnrZHAjixtEzBXFfyBPAo/xJq480MMM6ALgQNAV
	 M9nXOsV3cAqNA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/2] crash_dump: clear keys_header and reuse flag on
 error
From: Mike Rapoport <rppt@kernel.org>
To: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Cc: rppt@kernel.org, pasha.tatashin@soleen.com, pratyush@kernel.org, 
 ruirui.yang@linux.dev, coiby.xu@gmail.com, akpm@linux-foundation.org, 
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261220125633.6117-1-davemadmaxxx@gmail.com>
References: <20261220125633.6117-1-davemadmaxxx@gmail.com>
Date: Mon, 21 Dec 2026 17:44:10 +0200
Message-Id: <179786785070.2732184.17591369342771788082.b4-review@b4>
X-Mailer: b4 0.16.1-dev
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

> In crash_load_dm_crypt_keys(), if kexec_add_buffer() fails, kbuf.buffer
> (which points to the global keys_header) is freed, but keys_header is
> not reset to NULL. This leaves a dangling pointer that can trigger a
> double-free on a subsequent build_keys_header() call.
> 
> If is_dm_key_reused was enabled when kexec_add_buffer() fails, resetting
> keys_header to NULL without also clearing is_dm_key_reused would cause
> the next kexec_file_load() to skip build_keys_header() and pass a NULL
> kbuf.buffer to kexec_add_buffer().
> 
> Additionally, in build_keys_header(), returning early when a key lacks a
> description or when read_key_from_user_keyring() fails leaks the newly
> allocated, partially populated keys_header.
> 
> Use kfree_sensitive() to wipe plaintext dm-crypt key material before
> freeing keys_header, clear keys_header to NULL on both error paths, and
> reset is_dm_key_reused to false when kexec_add_buffer() fails.
> 
> Fixes: 479e58549b0f ("crash_dump: store dm crypt keys in kdump reserved memory")
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
> ---
> Changes in v2:
> - Reset is_dm_key_reused to false when clearing keys_header on
>   kexec_add_buffer() failure to avoid passing a NULL buffer on the next
>   kexec_file_load() (Sashiko AI review).
> - Use kfree_sensitive() instead of kvfree() to clear plaintext dm-crypt
>   key material on the error paths (Sashiko AI review).
> - Clarify commit message regarding kexec_crash_image and the reuse path
>   (Sashiko AI review).
> 
> Found by static analysis; compile-tested only.
> 
>  kernel/crash_dump_dm_crypt.c | 14 +++++++++++---
>  1 file changed, 11 insertions(+), 3 deletions(-)
>
> diff --git a/kernel/crash_dump_dm_crypt.c b/kernel/crash_dump_dm_crypt.c
> index c685497cd470e..bc40fa69bd885 100644
> --- a/kernel/crash_dump_dm_crypt.c
> +++ b/kernel/crash_dump_dm_crypt.c
> @@ -388,7 +388,8 @@ static int build_keys_header(void)
>  
>  		if (!key->description) {
>  			pr_warn("No key description for key %s\n", item->ci_name);
> -			return -EINVAL;
> +			r = -EINVAL;
> +			goto err_free;
>  		}
>  
>  		strscpy(keys_header->keys[i].key_desc, key->description,
> @@ -397,13 +398,18 @@ static int build_keys_header(void)
>  		if (r != 0) {
>  			kexec_dprintk("Failed to read key %s\n",
>  				      keys_header->keys[i].key_desc);
> -			return r;
> +			goto err_free;
>  		}
>  		i++;
>  		kexec_dprintk("Found key: %s\n", item->ci_name);
>  	}
>  
>  	return 0;
> +
> +err_free:
> +	kfree_sensitive(keys_header);
> +	keys_header = NULL;
> +	return r;

This does not fix a leak. keys_header is a global that is not lost on
return. The next build_keys_header() call frees it, and with reuse
disabled the partially filled header is never used. Freeing it here is
only hygiene, because it removes the plaintext keys that were already
copied. The commit message should not call it a leak fix, and this
hunk does not belong in a stable fix.

>  }
>  
>  int crash_load_dm_crypt_keys(struct kimage *image)
> @@ -441,7 +447,9 @@ int crash_load_dm_crypt_keys(struct kimage *image)
>  	r = kexec_add_buffer(&kbuf);
>  	if (r) {
>  		pr_err("Failed to call kexec_add_buffer, ret=%d\n", r);
> -		kvfree((void *)kbuf.buffer);
> +		kfree_sensitive(keys_header);
> +		keys_header = NULL;
> +		is_dm_key_reused = false;

This replaces the use-after-free with silently dropping the reused keys.
reuse is used to reload the crash kernel after CPU or memory hotplug
without reading the keys from the user keyring again.
kexec_file_load() has already freed the old kexec_crash_image at this
point, so after a failure any further write to reuse fails with -EINVAL.
The keys copied from reserved memory are lost, and the next load falls
back to build_keys_header(). That fails unless the logon keys are still
in the keyring.

If you leave keys_header alone here, retrying the load with reuse still
set works with the keys already in memory, and without reuse the next
build_keys_header() frees it as it does today.

Also, if you want to wipe the key material, the place to do that is the
kvfree() at the top of build_keys_header(), which runs on every reload.
Changing only the error paths is inconsistent.

-- 
Sincerely yours,
Mike.


