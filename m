Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 045D1606A336
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 01:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gPi6ul8+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDVBX7zn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CZj6QAh2L2/LJRg8YWhRhxcJx7MpIvex1zx4dWoHcEs=; b=gPi6ul8+zMKy98
	eMKCcGfaiydJv9pg6gWudD2Rpuf48jrEJt9RNzRUWC5lz3r4PRPUMpDEWTZh4j94j6+nVNRbqqCpW
	d0YEELP4e6YdcEjDZTVeApnNwn2O0IgPfrW49vn9WDKFwhsmM/6npg08qg0EyeWN5KTIeF7MxXGyn
	hMGJnHFFioVDp9DJIZiBMDwFzLIU6POMAgURTPLs532YOdL2L7p41VQRxGhpzgxARvTfkowBeisPr
	b5+BeWWbKIB8wF1G8s0dVZtS229tq/WtEKelQzEYfoZQLndORdz9pOnIRyHl3jG89yzK88JNULMZQ
	fOAZGVVtl0svumRpki2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcugK-00000005w3O-35mr;
	Mon, 14 Dec 2026 01:16:48 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcugJ-00000005w2O-0YAy
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 01:16:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 929BE60CD9;
	Mon, 14 Dec 2026 01:16:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1E091F0156A;
	Mon, 14 Dec 2026 01:16:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211006;
	bh=CZj6QAh2L2/LJRg8YWhRhxcJx7MpIvex1zx4dWoHcEs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=CDVBX7zndYpU1Swz1gLJxMwJzv4U+RcWS13639fUqa3sPFPKdW2GS5P3kVfU09kpW
	 +fDCMdXLUhFn9yhivS0+3P1Q6+Lm3O3QtZmPepqfl1wIX+tC4ABFr+NpGd2hzvpKZ3
	 5PRzl5pCROvB+Ydo+763shseFpw1LLhejVxhpAnDGMQjTsUt4YUNVJcTeJ9/oB1g8J
	 re9hxc17f2ylcR7yfaVxBXDkAmpHtygqe1yoJy9EzX74d7jeq5s6YreygDnsnwh3g2
	 9kXJJfycFN+2NJWDNaMxY87U83Qw5LZZEAuGSDZ+DLY4ycvvEJta9mIehwsriU9LSR
	 rjXmeuJ5nCC3Q==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 08/18] liveupdate: Let file handlers retrieve into
 an existing file
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-mm@kvack.org, Alexander Graf <graf@amazon.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Christian Brauner <brauner@kernel.org>, 
 David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jonathan Corbet <corbet@lwn.net>, "Liam R. Howlett" <liam@infradead.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
 Samiullah Khawaja <skhawaja@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261123233924.3970932-9-dmatlack@google.com>
References: <20261123233924.3970932-1-dmatlack@google.com>
 <20261123233924.3970932-9-dmatlack@google.com>
Date: Sun, 13 Dec 2026 20:16:34 -0500
Message-Id: <179721099443.2127881.4028783343218975948.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=7612; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=GVTOpwg7+LaFYgqPNktmuHQtgM+SrQu3JK3+IINjjps=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrH0N1n0HSnH2sXT0Mm0ov4GpumW871H1AS/KmJ
 onPJY2r/MCJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax9DdQAKCRC7dyhM23N6
 3nZTEACozf6xzyIcxDTBellS3zJQXZh8yK6niSTx1AWPJaN+q7avxuKOwGzLqp8pWoaYyQqEtdy
 FLsFZXSb3RaMg/ObeW8rbIx2lzyVxZsJST5mQOzotGIexwFgC0fHtSj0CJXlGFAdPCR3OSU4sy6
 8Z4CBW+DyRHFH/WOxyEsG0mJes7yUmiu562rPoIe0MPZ8jWbJ+Y+trm+u3faE4kDBUA4S7a232y
 1xRpn1IG4o7ClWilhrBpn5SmNK9lwV5ENfrgxa2gSLqaTCRa9Un5FGvN8fvXd7t3j0vd/AlAtbG
 Nb5KifzPVvAZZjJU3+mdVWhY0P4DSgCi9hHwqJRHUrHKMku6q6K0H3zFiHvcs9zotE9I5NW6EAn
 SfC6kSfS6IMaArHdmPT5UKpeCGqvF3XZtS7VvjO7sM6mYKE588n1eKqmyFOoL53ZTkcfj34fL7H
 bJwNoTsdnMNgQqd/dsXuK0jB3zrwMKGRIPXM+UdseUUldLZhW7zVyId926sUJors5/CW+ANm006
 qM3/4KRAhq2gjFYMpsLsjUqwHZcWurqe+3qVnoteCpg0GkDIZc3jBpJog5TcpsYeUATUgMvOtro
 x7ZsTQQS0wldxJjlEo+5TtqOf0LvPU2Y+2ne7zjRm9P2AIJBLKWniUPehw07iCjuz+IZMQtJA5E
 OpFjjdtiqMp6xXQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add liveupdate_claim_file() and liveupdate_unclaim_file(), which a file
> handler's .retrieve() callback can use to make LUO manage a file before
> restoring the preserved state into it.
> 
> LUO starts managing a retrieved file after .retrieve() returns it, and
> fails the retrieve if it already manages the file. That works for new
> files. The shmem file handler will restore tmpfs files into an existing
> file, though, and such a handler has to know that LUO accepts the file
> before it modifies it, not after the preserved state is consumed.
> Otherwise, it could restore into a file that is preserved in an outgoing
> session, or into a file that was already retrieved. Since preserve also
> makes LUO manage the file before calling the handler, claiming the file
> also keeps a concurrent preserve of the same file from racing with the
> retrieve.
> 
> If .retrieve() claimed the file it returns, LUO doesn't track it again.
> A callback that fails after claiming a file must unclaim it.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> ---
>  include/linux/liveupdate.h   | 20 +++++++++++
>  kernel/liveupdate/luo_file.c | 67 ++++++++++++++++++++++++++++++++++--
>  2 files changed, 85 insertions(+), 2 deletions(-)
>
> diff --git a/include/linux/liveupdate.h b/include/linux/liveupdate.h
> index e4ad0bf78a5c..03ac06a2b24a 100644
> --- a/include/linux/liveupdate.h
> +++ b/include/linux/liveupdate.h
> @@ -79,6 +79,8 @@ struct liveupdate_arg_spec {
>   *                    to the handler's expected argument size with any trailing
>   *                    bytes beyond the user-supplied size zero-filled. Valid
>   *                    only for the duration of the callback.
> + * @claimed:          For .retrieve(): Set while the callback has claimed a file
> + *                    with liveupdate_claim_file(). Private to LUO.
>   *
>   * This structure bundles all parameters for the file operation callbacks.
>   * The 'data' and 'file' fields are used for both input and output.
> @@ -92,6 +94,7 @@ struct liveupdate_file_op_args {
>  	u64 serialized_data;
>  	void *private_data;
>  	const void *arg;
> +	bool claimed;

Let's rename this to file_tracked, see below.

>  };
>  
>  /**
> @@ -306,6 +309,12 @@ int liveupdate_get_file_incoming(struct liveupdate_session *s, u64 token,
>  int liveupdate_get_token_outgoing(struct liveupdate_session *s,
>  				  struct file *file, u64 *tokenp);
>  
> +/* For .retrieve() callbacks that restore into an existing file */
> +int liveupdate_claim_file(struct liveupdate_file_op_args *args,
> +			  struct file *file);
> +void liveupdate_unclaim_file(struct liveupdate_file_op_args *args,
> +			     struct file *file);
> +

These are global LUO functions, and their names don't make it clear that 
they are only for .retrieve() callbacks. Also, matching the internal 
luo_track_file()/luo_untrack_file() helpers from the previous patch is 
clearer (and avoids "unclaim"). How about:

int liveupdate_retrieve_track_file(struct liveupdate_file_op_args *args,
                   struct file *file);
void liveupdate_retrieve_untrack_file(struct liveupdate_file_op_args *args);

If liveupdate_retrieve_track_file() also sets args->file = get_file(file),
then:
- the handler doesn't have to set args->file separately or pass @file
  again when untracking,
- we can't accidentally track one file and return another in args->file,
- luo_retrieve_file() can safely clean up if a failing handler forgets to
  untrack.

>  #else /* CONFIG_LIVEUPDATE */
>  
>  static inline bool liveupdate_enabled(void)
> @@ -370,5 +379,16 @@ static inline int liveupdate_get_token_outgoing(struct liveupdate_session *s,
>  	return -EOPNOTSUPP;
>  }
>  
> +static inline int liveupdate_claim_file(struct liveupdate_file_op_args *args,
> +					struct file *file)
> +{
> +	return -EOPNOTSUPP;
> +}
> +
> +static inline void liveupdate_unclaim_file(struct liveupdate_file_op_args *args,
> +					   struct file *file)
> +{
> +}
> +
>  #endif /* CONFIG_LIVEUPDATE */
>  #endif /* _LINUX_LIVEUPDATE_H */
> diff --git a/kernel/liveupdate/luo_file.c b/kernel/liveupdate/luo_file.c
> index d51bd75723fa..82ec05c7d3ce 100644
> --- a/kernel/liveupdate/luo_file.c
> +++ b/kernel/liveupdate/luo_file.c
> @@ -676,6 +676,9 @@ int luo_retrieve_file(struct luo_file_set *file_set, u64 token,
>  	err = luo_file->fh->ops->retrieve(&args);
>  	kfree(args.arg);
>  	if (err) {
> +		/* A handler that fails must unclaim the file it claimed. */
> +		WARN_ON_ONCE(args.claimed);
> +
>  		/*
>  		 * Keep the error code for later use unless the handler marked
>  		 * the failure as retryable (e.g. invalid user argument before
> @@ -686,9 +689,14 @@ int luo_retrieve_file(struct luo_file_set *file_set, u64 token,
>  		return err;
>  	}
>  
> -	err = luo_track_file(luo_file->fh, args.file);
> +	/* A file that the handler claimed is already tracked. */
> +	if (!args.claimed)
> +		err = luo_track_file(luo_file->fh, args.file);
>  	if (err) {
> -		/* A retrieved file is new, so it can't be tracked already. */
> +		/*
> +		 * A retrieved file that the handler didn't claim is new, so it
> +		 * can't be tracked already.
> +		 */
>  		WARN_ON_ONCE(err == -EBUSY);
>  
>  		/*
> @@ -1093,3 +1101,58 @@ int liveupdate_get_file_incoming(struct liveupdate_session *s, u64 token,
>  				 token, NULL, filep);
>  }
>  EXPORT_SYMBOL_GPL(liveupdate_get_file_incoming);
> +
> +/**
> + * liveupdate_claim_file - Claim the file that the preserved state is restored
> + *                         into.
> + * @args: The arguments of the .retrieve() callback.
> + * @file: The existing file that the callback restores the preserved state into.
> + *
> + * LUO starts managing the file that .retrieve() returns after the callback,
> + * and a file can only be managed once. A handler that restores the preserved
> + * state into an existing file, instead of a new one, must call this before
> + * modifying @file, so that a file that LUO already manages is rejected before
> + * the preserved state is consumed. For example, @file could be preserved in an
> + * outgoing session, or be another retrieved file.
> + *
> + * After a successful claim, the callback must either return @file in
> + * @args->file, or call liveupdate_unclaim_file() and fail.
> + *
> + * Context: Can only be called from a .retrieve() callback.
> + * Return: 0 on success, -EBUSY if LUO already manages @file, or another
> + *         negative errno on failure.
> + */
> +int liveupdate_claim_file(struct liveupdate_file_op_args *args,
> +			  struct file *file)
> +{
> +	int err;
> +
> +	if (WARN_ON_ONCE(args->claimed))
If we set args->file, here we can also add:
	if (WARN_ON_ONCE(!file || args->file || args->file_tracked))
> +		return -EINVAL;
> +
> +	err = luo_track_file(args->handler, file);
> +	if (err)
> +		return err;
> +

args->file = get_file(file);

> +	args->claimed = true;
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(liveupdate_claim_file);
> +
> +/**
> + * liveupdate_unclaim_file - Undo liveupdate_claim_file().
> + * @args: The arguments of the .retrieve() callback.
> + * @file: The file that was claimed.
> + *
> + * Context: Can only be called from a .retrieve() callback.
> + */
> +void liveupdate_unclaim_file(struct liveupdate_file_op_args *args,
> +			     struct file *file)
> +{
> +	if (WARN_ON_ONCE(!args->claimed))
> +		return;
> +
> +	luo_untrack_file(args->handler, file);

args->file = NULL;

-- 
Pasha


